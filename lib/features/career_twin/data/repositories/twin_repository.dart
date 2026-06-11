import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/core/network/supabase_provider.dart';
import 'package:careeros_mobile/features/career_twin/data/models/career_twin_model.dart';

class TwinRepositoryException implements Exception {
  final String message;
  TwinRepositoryException(this.message);
  @override
  String toString() => 'TwinRepositoryException: $message';
}

final twinRepositoryProvider = Provider<TwinRepository>((ref) {
  return TwinRepository(ref.watch(supabaseClientProvider));
});

class TwinRepository {
  final SupabaseClient _supabase;

  TwinRepository(this._supabase);

  /// Retrieves the career twin row for a specific user.
  /// Returns null if the twin doesn't exist yet.
  Future<CareerTwin?> fetchCareerTwin(String userId) async {
    try {
      final data = await _supabase
          .from('career_twins')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (data == null) return null;
      return CareerTwin.fromJson(data);
    } on PostgrestException catch (e) {
      throw TwinRepositoryException(e.message);
    } catch (e) {
      throw TwinRepositoryException('An unexpected error occurred while fetching the career twin.');
    }
  }

  /// Upserts the career targets into the career_twins table.
  /// This will insert a new row if one doesn't exist for the user, 
  /// or update the existing row.
  Future<CareerTwin> updateCareerTwin(CareerTwin twin) async {
    try {
      final data = await _supabase
          .from('career_twins')
          .upsert(twin.toJson())
          .select()
          .single();

      return CareerTwin.fromJson(data);
    } on PostgrestException catch (e) {
      throw TwinRepositoryException(e.message);
    } catch (e) {
      throw TwinRepositoryException('An unexpected error occurred while updating the career twin.');
    }
  }
}
