import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/models/career_event_model.dart';
import 'package:careeros_mobile/domain/models/career_graph_model.dart';
import 'package:careeros_mobile/features/career_graph/data/repositories/supabase_career_graph_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CareerGraphState
// ─────────────────────────────────────────────────────────────────────────────
class CareerGraphState {
  final CareerGraphModel? graph;
  final List<CareerEventModel> recentEvents;
  final Map<String, int> sectorInterestScores;
  final bool isLoading;
  final String? error;

  const CareerGraphState({
    this.graph,
    this.recentEvents = const [],
    this.sectorInterestScores = const {},
    this.isLoading = false,
    this.error,
  });

  CareerGraphState copyWith({
    CareerGraphModel? graph,
    List<CareerEventModel>? recentEvents,
    Map<String, int>? sectorInterestScores,
    bool? isLoading,
    String? error,
  }) {
    return CareerGraphState(
      graph: graph ?? this.graph,
      recentEvents: recentEvents ?? this.recentEvents,
      sectorInterestScores: sectorInterestScores ?? this.sectorInterestScores,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  /// Returns ordered list of (sectorKey, score) pairs, highest first.
  List<(String, int)> get orderedSectorInterests {
    final entries = sectorInterestScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.map((e) => (e.key, e.value)).toList();
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CareerGraphNotifier
// ─────────────────────────────────────────────────────────────────────────────
class CareerGraphNotifier extends StateNotifier<CareerGraphState> {
  final SupabaseCareerGraphRepository _repository;

  CareerGraphNotifier(this._repository) : super(const CareerGraphState());

  /// Initialize: loads from Isar cache, then refreshes from Supabase.
  Future<void> initialize(String userId) async {
    state = state.copyWith(isLoading: true);
    try {
      // 1. Isar cache first — instant
      final graph = await _repository.getGraph(userId);
      final events = await _repository.getUserTimeline(userId, limit: 30);
      final scores = graph?.sectorInterestScores ?? {};

      state = state.copyWith(
        graph: graph,
        recentEvents: events,
        sectorInterestScores: scores,
        isLoading: false,
      );

      // 2. Supabase refresh — background
      _repository.refreshFromRemote(userId).then((_) async {
        final refreshedGraph = await _repository.getGraph(userId);
        if (refreshedGraph != null && mounted) {
          state = state.copyWith(
            graph: refreshedGraph,
            sectorInterestScores: refreshedGraph.sectorInterestScores,
          );
        }
      });

      // 3. Push any pending events
      _repository.syncPendingEvents(userId);

    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Record a career event and recompute graph intelligence.
  Future<void> recordEvent({
    required String userId,
    required String recruitmentId,
    required String sectorKey,
    required String eventType,
    Map<String, dynamic> extraPayload = const {},
  }) async {
    final payload = {
      'sector_key': sectorKey,
      ...extraPayload,
    };

    final event = CareerEventModel()
      ..userId = userId
      ..recruitmentId = recruitmentId
      ..eventType = eventType
      ..payload = payload.toString()
      ..source = 'USER'
      ..occurredAt = DateTime.now()
      ..synced = false;

    await _repository.recordCareerEvent(event);

    // Refresh local state
    final updatedEvents = await _repository.getUserTimeline(userId, limit: 30);
    final updatedScores = await _repository.computeSectorInterestScores(userId);

    if (mounted) {
      state = state.copyWith(
        recentEvents: updatedEvents,
        sectorInterestScores: updatedScores,
      );
    }
  }

  /// Update which sectors the user is actively tracking.
  Future<void> updateTrackedSectors(String userId, List<String> sectors) async {
    // Optimistic update
    final prevGraph = state.graph;
    state = state.copyWith(
      graph: state.graph.copyWithSectors(sectors),
    );
    try {
      await _repository.updateTrackedSectors(userId, sectors);
    } catch (e) {
      // Revert on failure
      if (mounted) state = state.copyWith(graph: prevGraph);
    }
  }

  /// Update career goals.
  Future<void> updateCareerGoals(String userId, List<String> goals) async {
    final prevGraph = state.graph;
    state = state.copyWith(
      graph: state.graph.copyWithGoals(goals),
    );
    try {
      await _repository.updateCareerGoals(userId, goals);
    } catch (e) {
      if (mounted) state = state.copyWith(graph: prevGraph);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Providers
// ─────────────────────────────────────────────────────────────────────────────
final careerGraphRepositoryProvider = Provider<SupabaseCareerGraphRepository>((ref) {
  return SupabaseCareerGraphRepository();
});

final careerGraphProvider = StateNotifierProvider<CareerGraphNotifier, CareerGraphState>((ref) {
  final repo = ref.watch(careerGraphRepositoryProvider);
  return CareerGraphNotifier(repo);
});

// ─────────────────────────────────────────────────────────────────────────────
// CareerGraphModel extension — helper copyWith for graph fields
// ─────────────────────────────────────────────────────────────────────────────
extension CareerGraphModelCopy on CareerGraphModel? {
  CareerGraphModel? copyWithSectors(List<String> sectors) {
    if (this == null) return null;
    return CareerGraphModel()
      ..userId = this!.userId
      ..trackedSectors = sectors
      ..sectorInterestScoresJson = this!.sectorInterestScoresJson
      ..preparationStreams = this!.preparationStreams
      ..examAttemptsJson = this!.examAttemptsJson
      ..careerGoals = this!.careerGoals
      ..lastComputedAt = DateTime.now()
      ..totalEventsProcessed = this!.totalEventsProcessed
      ..synced = false;
  }

  CareerGraphModel? copyWithGoals(List<String> goals) {
    if (this == null) return null;
    return CareerGraphModel()
      ..userId = this!.userId
      ..trackedSectors = this!.trackedSectors
      ..sectorInterestScoresJson = this!.sectorInterestScoresJson
      ..preparationStreams = this!.preparationStreams
      ..examAttemptsJson = this!.examAttemptsJson
      ..careerGoals = goals
      ..lastComputedAt = DateTime.now()
      ..totalEventsProcessed = this!.totalEventsProcessed
      ..synced = this!.synced;
  }
}
