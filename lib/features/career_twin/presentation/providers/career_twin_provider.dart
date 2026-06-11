import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:careeros_mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:careeros_mobile/features/career_twin/data/models/career_twin_model.dart';
import 'package:careeros_mobile/features/career_twin/data/repositories/twin_repository.dart';

part 'career_twin_provider.g.dart';

@riverpod
class CareerTwinNotifier extends _$CareerTwinNotifier {
  @override
  FutureOr<CareerTwin?> build() async {
    // 1. Get the current authenticated user
    final authState = ref.watch(authNotifierProvider);
    final userId = authState.value?.id;

    if (userId == null) {
      // If no user is logged in, there is no twin to fetch
      return null;
    }

    // 2. Fetch the user's twin data from Supabase
    final repo = ref.watch(twinRepositoryProvider);
    return await repo.fetchCareerTwin(userId);
  }

  /// Updates the career twin using an Optimistic UI pattern.
  Future<void> updateTwinData({
    String? targetRole,
    String? targetCountry,
    String? currentStatus,
  }) async {
    final userId = ref.read(authNotifierProvider).value?.id;
    if (userId == null) {
      throw Exception('Cannot update twin: User is not authenticated.');
    }

    // Capture the previous state to allow for a rollback if the network fails
    final previousState = state;
    final previousTwin = previousState.value;

    // Construct the optimistic twin. 
    // If a twin already exists, we copy it and apply the new fields.
    // If it doesn't exist, we construct a brand new one.
    final optimisticTwin = previousTwin?.copyWith(
          targetRole: targetRole ?? previousTwin.targetRole,
          targetCountry: targetCountry ?? previousTwin.targetCountry,
          currentStatus: currentStatus ?? previousTwin.currentStatus,
        ) ??
        CareerTwin(
          userId: userId,
          targetRole: targetRole,
          targetCountry: targetCountry,
          currentStatus: currentStatus,
        );

    // 1. Optimistic Update: Immediately update the local state so the UI reflects the change
    state = AsyncValue.data(optimisticTwin);

    try {
      // 2. Network Write: Send the update to Supabase in the background
      final repo = ref.read(twinRepositoryProvider);
      final updatedTwin = await repo.updateCareerTwin(optimisticTwin);
      
      // We can optionally refresh the state with the authoritative server response
      // (This handles any server-side generated fields like updated_at)
      state = AsyncValue.data(updatedTwin);
    } catch (error, stackTrace) {
      // 3. Rollback: If the network call fails, revert the state to what it was before
      state = previousState;
      
      // Re-throw the error so the UI layer can catch it and display a Snackbar
      throw Exception('Failed to update Career Twin. Changes reverted. Error: $error');
    }
  }
}
