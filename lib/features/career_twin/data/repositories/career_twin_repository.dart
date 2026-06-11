import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/career_twin_model.dart';
import '../models/skill_model.dart';
import '../models/project_model.dart';
import '../models/certificate_model.dart';

part 'career_twin_repository.g.dart';

class CareerTwinRepositoryException implements Exception {
  final String message;
  CareerTwinRepositoryException(this.message);
  @override
  String toString() => 'CareerTwinRepositoryException: $message';
}

@riverpod
CareerTwinRepository careerTwinRepository(CareerTwinRepositoryRef ref) {
  return CareerTwinRepository(Supabase.instance.client);
}

class CareerTwinRepository {
  final SupabaseClient _supabase;
  CareerTwinRepository(this._supabase);

  // ─── Career Twin ────────────────────────────────────────────────────────
  Future<CareerTwinModel?> getCareerTwin(String userId) async {
    try {
      final data = await _supabase.from('career_twin').select().eq('user_id', userId).maybeSingle();
      if (data == null) return null;
      return CareerTwinModel.fromJson(data);
    } catch (e) {
      throw CareerTwinRepositoryException('Failed to fetch twin: $e');
    }
  }

  Future<CareerTwinModel> upsertCareerTwin(CareerTwinModel twin) async {
    try {
      final data = await _supabase.from('career_twin').upsert(twin.toJson()).select().single();
      return CareerTwinModel.fromJson(data);
    } catch (e) {
      throw CareerTwinRepositoryException('Failed to upsert twin: $e');
    }
  }

  // ─── Skills ─────────────────────────────────────────────────────────────
  Future<List<SkillModel>> getSkills(String userId) async {
    try {
      final data = await _supabase.from('skills').select().eq('user_id', userId);
      return data.map((json) => SkillModel.fromJson(json)).toList();
    } catch (e) {
      throw CareerTwinRepositoryException('Failed to fetch skills: $e');
    }
  }

  // ─── Projects ───────────────────────────────────────────────────────────
  Future<List<ProjectModel>> getProjects(String userId) async {
    try {
      final data = await _supabase.from('projects').select().eq('user_id', userId);
      return data.map((json) => ProjectModel.fromJson(json)).toList();
    } catch (e) {
      throw CareerTwinRepositoryException('Failed to fetch projects: $e');
    }
  }

  // ─── Certificates ───────────────────────────────────────────────────────
  Future<List<CertificateModel>> getCertificates(String userId) async {
    try {
      final data = await _supabase.from('certificates').select().eq('user_id', userId);
      return data.map((json) => CertificateModel.fromJson(json)).toList();
    } catch (e) {
      throw CareerTwinRepositoryException('Failed to fetch certificates: $e');
    }
  }
}