import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/mission_model.dart';
import '../models/user_mission_model.dart';
import '../models/evidence_model.dart';

part 'missions_repository.g.dart';

class MissionsRepositoryException implements Exception {
  final String message;
  MissionsRepositoryException(this.message);
  @override
  String toString() => 'MissionsRepositoryException: $message';
}

@riverpod
MissionsRepository missionsRepository(MissionsRepositoryRef ref) {
  return MissionsRepository(Supabase.instance.client);
}

class MissionsRepository {
  final SupabaseClient _supabase;
  MissionsRepository(this._supabase);

  // ─── Global Missions ────────────────────────────────────────────────────
  Future<List<MissionModel>> getAvailableMissions(String trackType) async {
    try {
      final data = await _supabase.from('missions').select().eq('track_type', trackType);
      return data.map((json) => MissionModel.fromJson(json)).toList();
    } catch (e) {
      throw MissionsRepositoryException('Failed to fetch missions: $e');
    }
  }

  // ─── User Missions ──────────────────────────────────────────────────────
  Future<List<UserMissionModel>> getUserMissions(String userId) async {
    try {
      final data = await _supabase.from('user_missions').select().eq('user_id', userId);
      return data.map((json) => UserMissionModel.fromJson(json)).toList();
    } catch (e) {
      throw MissionsRepositoryException('Failed to fetch user missions: $e');
    }
  }

  Future<UserMissionModel> assignMission(UserMissionModel userMission) async {
    try {
      final data = await _supabase.from('user_missions').insert(userMission.toJson()).select().single();
      return UserMissionModel.fromJson(data);
    } catch (e) {
      throw MissionsRepositoryException('Failed to assign mission: $e');
    }
  }

  // ─── Evidence ───────────────────────────────────────────────────────────
  Future<EvidenceModel> submitEvidence(EvidenceModel evidence) async {
    try {
      final data = await _supabase.from('evidence').insert(evidence.toJson()).select().single();
      return EvidenceModel.fromJson(data);
    } catch (e) {
      throw MissionsRepositoryException('Failed to submit evidence: $e');
    }
  }
}
