import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile_model.dart';

part 'profile_repository.g.dart';

class ProfileRepositoryException implements Exception {
  final String message;
  ProfileRepositoryException(this.message);
  @override
  String toString() => 'ProfileRepositoryException: $message';
}

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  return ProfileRepository(Supabase.instance.client);
}

class ProfileRepository {
  final SupabaseClient _supabase;
  ProfileRepository(this._supabase);

  Future<ProfileModel?> getProfile(String userId) async {
    try {
      final data = await _supabase.from('profiles').select().eq('id', userId).maybeSingle();
      if (data == null) return null;
      return ProfileModel.fromJson(data);
    } catch (e) {
      throw ProfileRepositoryException('Failed to fetch profile: $e');
    }
  }

  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    try {
      final data = await _supabase
          .from('profiles')
          .update(profile.toJson())
          .eq('id', profile.id)
          .select()
          .single();
      return ProfileModel.fromJson(data);
    } catch (e) {
      throw ProfileRepositoryException('Failed to update profile: $e');
    }
  }
}
