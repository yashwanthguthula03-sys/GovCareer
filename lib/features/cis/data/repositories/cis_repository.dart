import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/cis_career_model.dart';
import '../models/cis_skill_model.dart';

part 'cis_repository.g.dart';

class CisRepositoryException implements Exception {
  final String message;
  CisRepositoryException(this.message);
  @override
  String toString() => 'CisRepositoryException: $message';
}

@riverpod
CisRepository cisRepository(CisRepositoryRef ref) {
  return CisRepository(Supabase.instance.client);
}

class CisRepository {
  final SupabaseClient _supabase;
  CisRepository(this._supabase);

  /// Fetch all available global careers
  Future<List<CisCareerModel>> getAllCareers() async {
    try {
      final data = await _supabase.from('cis_careers').select().order('career_name');
      return data.map((json) => CisCareerModel.fromJson(json)).toList();
    } catch (e) {
      throw CisRepositoryException('Failed to fetch careers: $e');
    }
  }

  /// Fetch a specific career by ID
  Future<CisCareerModel?> getCareerDetails(String careerId) async {
    try {
      final data = await _supabase.from('cis_careers').select().eq('id', careerId).maybeSingle();
      if (data == null) return null;
      return CisCareerModel.fromJson(data);
    } catch (e) {
      throw CisRepositoryException('Failed to fetch career details: $e');
    }
  }

  /// Fetch all skills associated with a specific career
  /// This utilizes a join through cis_career_skills to cis_skills
  Future<List<CisSkillModel>> getSkillsForCareer(String careerId) async {
    try {
      final data = await _supabase
          .from('cis_career_skills')
          .select('cis_skills(*)')
          .eq('career_id', careerId);
          
      // Extract the nested 'cis_skills' objects and parse them
      final skillsData = data.map((item) => item['cis_skills'] as Map<String, dynamic>).toList();
      return skillsData.map((json) => CisSkillModel.fromJson(json)).toList();
    } catch (e) {
      throw CisRepositoryException('Failed to fetch skills for career: $e');
    }
  }
}
