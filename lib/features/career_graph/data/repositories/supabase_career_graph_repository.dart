import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/services/database_service.dart';
import 'package:careeros_mobile/domain/models/career_event_model.dart';
import 'package:careeros_mobile/domain/models/career_graph_model.dart';
import 'career_graph_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// SupabaseCareerGraphRepository
//
// Strategy:
//   READ  → Isar cache first (always instant, no network required)
//   WRITE → Isar immediately (optimistic), then Edge Function async
//   SYNC  → Supabase is the authority; pull refreshes Isar
//
// Zero-Trust: userId is NEVER trusted from the client body.
//   The Edge Function derives it from the server-validated JWT.
// ─────────────────────────────────────────────────────────────────────────────
class SupabaseCareerGraphRepository implements CareerGraphRepository {
  final SupabaseClient _supabase;
  final Isar _isar;

  SupabaseCareerGraphRepository({
    SupabaseClient? supabase,
    Isar? isar,
  })  : _supabase = supabase ?? Supabase.instance.client,
        _isar = isar ?? DatabaseService.instance;

  // ── READ ────────────────────────────────────────────────────────────────────

  @override
  Future<CareerGraphModel?> getGraph(String userId) async {
    return await _isar.careerGraphModels
        .filter()
        .userIdEqualTo(userId)
        .findFirst();
  }

  @override
  Future<List<CareerEventModel>> getTimelineForRecruitment(String recruitmentId) async {
    return await _isar.careerEventModels
        .filter()
        .recruitmentIdEqualTo(recruitmentId)
        .sortByOccurredAtDesc()
        .findAll();
  }

  @override
  Future<List<CareerEventModel>> getUserTimeline(String userId, {int limit = 50}) async {
    return await _isar.careerEventModels
        .filter()
        .userIdEqualTo(userId)
        .sortByOccurredAtDesc()
        .limit(limit)
        .findAll();
  }

  // ── WRITE ───────────────────────────────────────────────────────────────────

  @override
  Future<void> recordCareerEvent(CareerEventModel event) async {
    // Step 1: Write to Isar immediately (optimistic, offline-safe)
    await _isar.writeTxn(() async {
      await _isar.careerEventModels.put(event);
    });

    // Step 2: Push to Supabase Edge Function (async, non-blocking)
    _syncEventToSupabase(event);
  }

  void _syncEventToSupabase(CareerEventModel event) async {
    try {
      final response = await _supabase.functions.invoke(
        'update_career_graph',
        body: {
          'action': 'record_event',
          'payload': {
            'recruitment_id': event.recruitmentId,
            'event_type': event.eventType,
            'payload': event.payload,
            'source': event.source,
            'occurred_at': event.occurredAt.toIso8601String(),
          },
        },
      );

      if (response.status == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        final remoteId = data['event_id']?.toString();
        if (remoteId != null) {
          // Mark as synced and save remote ID
          await _isar.writeTxn(() async {
            event.remoteId = remoteId;
            event.synced = true;
            await _isar.careerEventModels.put(event);
          });
        }
        // Recompute graph after event recorded
        _recomputeGraphLocally(event.userId);
      }
    } catch (e) {
      debugPrint('⚠️ CareerGraph sync failed (will retry on next launch): $e');
      // event.synced remains false — OfflineSyncService will retry
    }
  }

  @override
  Future<void> updateTrackedSectors(String userId, List<String> sectors) async {
    // Optimistic Isar update
    await _isar.writeTxn(() async {
      var graph = await _isar.careerGraphModels.filter().userIdEqualTo(userId).findFirst()
          ?? (_buildEmptyGraph(userId));
      graph.trackedSectors = sectors;
      graph.lastComputedAt = DateTime.now();
      graph.synced = false;
      await _isar.careerGraphModels.put(graph);
    });

    // Async Edge Function sync
    try {
      await _supabase.functions.invoke(
        'update_career_graph',
        body: {
          'action': 'update_sectors',
          'payload': {'tracked_sectors': sectors},
        },
      );
      await _isar.writeTxn(() async {
        final graph = await _isar.careerGraphModels.filter().userIdEqualTo(userId).findFirst();
        if (graph != null) {
          graph.synced = true;
          await _isar.careerGraphModels.put(graph);
        }
      });
    } catch (e) {
      debugPrint('⚠️ Sector update sync failed: $e');
    }
  }

  @override
  Future<void> updateCareerGoals(String userId, List<String> goals) async {
    await _isar.writeTxn(() async {
      var graph = await _isar.careerGraphModels.filter().userIdEqualTo(userId).findFirst()
          ?? _buildEmptyGraph(userId);
      graph.careerGoals = goals;
      graph.synced = false;
      await _isar.careerGraphModels.put(graph);
    });

    try {
      await _supabase.functions.invoke(
        'update_career_graph',
        body: {
          'action': 'update_goals',
          'payload': {'career_goals': goals},
        },
      );
    } catch (e) {
      debugPrint('⚠️ Goals update sync failed: $e');
    }
  }

  // ── INTELLIGENCE ─────────────────────────────────────────────────────────────

  @override
  Future<Map<String, int>> computeSectorInterestScores(String userId) async {
    // Scoring weights:
    //   APPLIED / JOINED       = 100 pts
    //   EXAM_TAKEN             = 80 pts
    //   FORM_SUBMITTED         = 60 pts
    //   TRACKED                = 30 pts
    //   ADMIT_CARD_DOWNLOADED  = 20 pts
    //   RESULT_CHECKED         = 10 pts

    const weights = {
      CareerEventType.applied:             100,
      CareerEventType.joined:              100,
      CareerEventType.examTaken:            80,
      CareerEventType.formSubmitted:        60,
      CareerEventType.tracked:              30,
      CareerEventType.admitCardDownloaded:  20,
      CareerEventType.resultChecked:        10,
    };

    final events = await _isar.careerEventModels
        .filter()
        .userIdEqualTo(userId)
        .findAll();

    final rawScores = <String, int>{};

    for (final event in events) {
      // Decode sector from payload JSON
      try {
        final payloadMap = jsonDecode(event.payload) as Map<String, dynamic>? ?? {};
        final sector = payloadMap['sector_key']?.toString();
        if (sector == null || sector.isEmpty) continue;

        final weight = weights[event.eventType] ?? 0;

        // Recency decay — events older than 6 months count half
        final ageMonths = DateTime.now().difference(event.occurredAt).inDays / 30;
        final decayFactor = ageMonths > 6 ? 0.5 : 1.0;

        rawScores[sector] = (rawScores[sector] ?? 0) + (weight * decayFactor).round();
      } catch (_) {
        continue;
      }
    }

    if (rawScores.isEmpty) return {};

    // Normalize to 0–100
    final maxScore = rawScores.values.reduce((a, b) => a > b ? a : b);
    if (maxScore == 0) return rawScores;

    return rawScores.map((k, v) => MapEntry(k, ((v / maxScore) * 100).round()));
  }

  // ── SYNC ─────────────────────────────────────────────────────────────────────

  @override
  Future<void> syncPendingEvents(String userId) async {
    final pending = await _isar.careerEventModels
        .filter()
        .userIdEqualTo(userId)
        .syncedEqualTo(false)
        .findAll();

    for (final event in pending) {
      _syncEventToSupabase(event);
    }
  }

  @override
  Future<void> refreshFromRemote(String userId) async {
    try {
      // Pull career graph from Supabase
      final graphResponse = await _supabase
          .from('career_graph')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (graphResponse != null) {
        final graph = _graphFromSupabaseJson(graphResponse);
        await _isar.writeTxn(() async {
          await _isar.careerGraphModels.put(graph);
        });
      }

      // Pull recent career events from Supabase (last 90 days)
      final cutoff = DateTime.now().subtract(const Duration(days: 90)).toIso8601String();
      final eventsResponse = await _supabase
          .from('career_events')
          .select()
          .eq('user_id', userId)
          .gte('occurred_at', cutoff)
          .order('occurred_at', ascending: false)
          .limit(200);

      if (eventsResponse is List) {
        final events = eventsResponse
            .map((e) => _eventFromSupabaseJson(e as Map<String, dynamic>, userId))
            .toList();
        await _isar.writeTxn(() async {
          for (final event in events) {
            await _isar.careerEventModels.put(event);
          }
        });
      }
    } catch (e) {
      debugPrint('⚠️ CareerGraph remote refresh failed: $e');
    }
  }

  // ── PRIVATE HELPERS ─────────────────────────────────────────────────────────

  CareerGraphModel _buildEmptyGraph(String userId) {
    return CareerGraphModel()
      ..userId = userId
      ..trackedSectors = []
      ..sectorInterestScoresJson = '{}'
      ..preparationStreams = []
      ..examAttemptsJson = '[]'
      ..careerGoals = []
      ..lastComputedAt = DateTime.now()
      ..totalEventsProcessed = 0
      ..synced = false;
  }

  CareerGraphModel _graphFromSupabaseJson(Map<String, dynamic> json) {
    final model = CareerGraphModel()
      ..userId = json['user_id']?.toString() ?? ''
      ..trackedSectors = (json['tracked_sectors'] as List?)?.map((e) => e.toString()).toList() ?? []
      ..sectorInterestScoresJson = jsonEncode(json['sector_interest_scores'] ?? {})
      ..preparationStreams = (json['preparation_streams'] as List?)?.map((e) => e.toString()).toList() ?? []
      ..examAttemptsJson = jsonEncode(json['exam_attempts'] ?? [])
      ..careerGoals = (json['career_goals'] as List?)?.map((e) => e.toString()).toList() ?? []
      ..lastComputedAt = json['last_computed_at'] != null
          ? DateTime.tryParse(json['last_computed_at'].toString()) ?? DateTime.now()
          : DateTime.now()
      ..totalEventsProcessed = (json['total_events_processed'] as num?)?.toInt() ?? 0
      ..synced = true;
    return model;
  }

  CareerEventModel _eventFromSupabaseJson(Map<String, dynamic> json, String userId) {
    return CareerEventModel()
      ..remoteId = json['id']?.toString()
      ..userId = userId
      ..recruitmentId = json['recruitment_id']?.toString() ?? ''
      ..eventType = json['event_type']?.toString() ?? ''
      ..payload = jsonEncode(json['payload'] ?? {})
      ..source = json['source']?.toString() ?? 'SYSTEM'
      ..occurredAt = json['occurred_at'] != null
          ? DateTime.tryParse(json['occurred_at'].toString()) ?? DateTime.now()
          : DateTime.now()
      ..synced = true;
  }

  void _recomputeGraphLocally(String userId) async {
    try {
      final scores = await computeSectorInterestScores(userId);
      final scoresJson = jsonEncode(scores);
      await _isar.writeTxn(() async {
        final graph = await _isar.careerGraphModels.filter().userIdEqualTo(userId).findFirst()
            ?? _buildEmptyGraph(userId);
        graph.sectorInterestScoresJson = scoresJson;
        graph.lastComputedAt = DateTime.now();
        await _isar.careerGraphModels.put(graph);
      });
    } catch (e) {
      debugPrint('⚠️ Graph recomputation failed: $e');
    }
  }
}
