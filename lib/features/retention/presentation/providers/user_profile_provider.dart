import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/services/database_service.dart';

final userProfileProvider = StreamProvider.autoDispose<UserProfileModel?>((ref) {
  final supabase = Supabase.instance.client;
  final userId = supabase.auth.currentUser?.id;

  if (userId == null) {
    // Return a mocked stream if no user is logged in for development
    return Stream.value(
      UserProfileModel(
        id: 'mock_id',
        fullName: 'Yashwanth',
        // Leaving other fields null to simulate incomplete profile
      ),
    );
  }

  return DatabaseService.watchUserProfile(userId);
});
