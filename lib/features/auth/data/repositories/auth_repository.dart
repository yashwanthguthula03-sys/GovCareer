import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/core/network/supabase_provider.dart';

part 'auth_repository.g.dart';

class AuthRepositoryException implements Exception {
  final String message;
  AuthRepositoryException(this.message);
  @override
  String toString() => 'AuthRepositoryException: $message';
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref.watch(supabaseClientProvider));
}

class AuthRepository {
  final SupabaseClient _supabase;
  AuthRepository(this._supabase);

  /// Exposes the Supabase AuthState stream directly
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  /// Get the current logged-in user
  User? get currentUser => _supabase.auth.currentUser;

  /// Sign up a new user with email and password
  Future<AuthResponse> signUp({required String email, required String password}) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      return response;
    } on AuthException catch (e) {
      throw AuthRepositoryException(e.message);
    } catch (e) {
      throw AuthRepositoryException('An unexpected error occurred during sign up.');
    }
  }

  /// Sign in an existing user with email and password
  Future<AuthResponse> signIn({required String email, required String password}) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } on AuthException catch (e) {
      throw AuthRepositoryException(e.message);
    } catch (e) {
      throw AuthRepositoryException('An unexpected error occurred during sign in.');
    }
  }

  /// Sign out the current user
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } on AuthException catch (e) {
      throw AuthRepositoryException(e.message);
    } catch (e) {
      throw AuthRepositoryException('An unexpected error occurred during sign out.');
    }
  }
}
