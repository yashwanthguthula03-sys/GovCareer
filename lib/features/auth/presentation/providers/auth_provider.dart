import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late StreamSubscription<AuthState> _authStateSubscription;

  @override
  AsyncValue<User?> build() {
    // 1. Initialize the state with the current user synchronously if available
    final authRepo = ref.watch(authRepositoryProvider);
    state = AsyncValue.data(authRepo.currentUser);

    // 2. Listen to the stream for session changes (login/logout/token refresh)
    _authStateSubscription = authRepo.authStateChanges.listen((authState) {
      final user = authState.session?.user;
      state = AsyncValue.data(user);
    }, onError: (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    });

    // 3. Clean up the subscription when the provider is destroyed
    ref.onDispose(() {
      _authStateSubscription.cancel();
    });

    // Return the current state to satisfy the AsyncNotifier build signature
    return state;
  }

  Future<void> signUp({required String email, required String password}) async {
    state = const AsyncValue.loading();
    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.signUp(email: email, password: password);
      // The stream subscription will automatically update the state upon success
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncValue.loading();
    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.signIn(email: email, password: password);
      // The stream subscription will automatically update the state upon success
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    try {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.signOut();
      // The stream subscription will automatically update the state to null upon success
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
