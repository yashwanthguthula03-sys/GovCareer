import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/user_profile_provider.dart';
import 'package:careeros_mobile/services/dashboard_snapshot_service.dart';
import 'package:careeros_mobile/services/database_service.dart';

class OnboardingNotifier extends StateNotifier<UserProfileModel> {
  final Ref _ref;

  OnboardingNotifier(this._ref)
      : super(UserProfileModel(id: Supabase.instance.client.auth.currentUser?.id ?? 'temp_user'));

  void updateDob(String dob) {
    state = state.copyWith(dateOfBirth: dob);
  }

  void updateCategory(String category) {
    state = state.copyWith(category: category);
  }

  void updateEducation(String highestDegree, {String? branch}) {
    state = state.copyWith(highestDegree: highestDegree, branch: branch);
  }

  void updateState(String homeState) {
    state = state.copyWith(state: homeState);
  }

  void setPrimaryGoal(String goal) {
    state = state.copyWith(primaryGoal: goal);
  }

  void toggleSecondaryGoal(String goal) {
    final currentSecondary = List<String>.from(state.secondaryGoals);
    if (currentSecondary.contains(goal)) {
      currentSecondary.remove(goal);
    } else {
      currentSecondary.add(goal);
    }
    state = state.copyWith(secondaryGoals: currentSecondary);
  }

  Future<bool> submitProfile() async {
    final supabase = Supabase.instance.client;
    final userId = supabase.auth.currentUser?.id ?? 'temp_user';

    final finalState = state.copyWith(id: userId, syncStatus: 'pending');
    
    // 1. Instantly Save Locally via Isar (Offline-First)
    try {
      final isar = DatabaseService.instance;
      await isar.writeTxn(() async {
        await isar.userProfileModels.put(finalState);
      });
      print('✅ Profile saved locally to Isar (syncStatus: pending)');
    } catch (e) {
      print('🔥 ISAR SAVE ERROR: $e');
      return false; // If local save fails, we must abort
    }

    // Refresh providers immediately using local state
    _ref.invalidate(userProfileProvider);
    _ref.invalidate(dashboardSnapshotProvider);

    // 2. Background Sync to Supabase
    _syncToSupabase(finalState, supabase).ignore();

    return true; // Immediately unblock UI
  }

  Future<void> _syncToSupabase(UserProfileModel localState, SupabaseClient supabase) async {
    try {
      final payload = localState.toJson();
      payload['completion_percentage'] = localState.completionPercentage;
      
      await supabase.from('v5_user_profiles').upsert(payload);
      
      // Update Isar to synced
      final isar = DatabaseService.instance;
      final syncedState = localState.copyWith(syncStatus: 'synced');
      await isar.writeTxn(() async {
        await isar.userProfileModels.put(syncedState);
      });
      print('✅ Profile sync completed to Supabase');
    } catch (e) {
      print('🔥 SUPABASE BACKGROUND SYNC ERROR: $e');
      // Silently catch. The local state remains 'pending'.
      // A future sync worker can pick it up.
    }
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, UserProfileModel>((ref) {
  return OnboardingNotifier(ref);
});
