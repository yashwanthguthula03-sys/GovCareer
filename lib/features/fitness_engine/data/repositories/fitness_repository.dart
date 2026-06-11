import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/network/supabase_provider.dart';
import '../models/fitness_score_model.dart';

part 'fitness_repository.g.dart';

class FitnessRepositoryException implements Exception {
  final String message;
  FitnessRepositoryException(this.message);
  @override
  String toString() => 'FitnessRepositoryException: $message';
}

@riverpod
FitnessRepository fitnessRepository(FitnessRepositoryRef ref) {
  return FitnessRepository(ref.watch(supabaseClientProvider));
}

class FitnessRepository {
  final SupabaseClient _supabase;

  FitnessRepository(this._supabase);

  /// Retrieves the user's fitness score.
  /// Auto-inserts a default row if one doesn't exist.
  Future<FitnessScore> fetchUserScore(String userId) async {
    try {
      final data = await _supabase
          .from('fitness_scores')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (data != null) {
        return FitnessScore.fromJson(data);
      }

      // If data is null, the user is new. Auto-insert default values.
      final defaultData = await _supabase
          .from('fitness_scores')
          .insert({
            'user_id': userId,
            'base_fitness': 10,
            'momentum_multiplier': 1.0,
            // last_calculated will default to now() automatically in SQL
          })
          .select()
          .single();

      return FitnessScore.fromJson(defaultData);
    } on PostgrestException catch (e) {
      throw FitnessRepositoryException(e.message);
    } catch (e) {
      throw FitnessRepositoryException('An unexpected error occurred fetching the fitness score.');
    }
  }
}
