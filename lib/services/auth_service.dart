import 'package:supabase_flutter/supabase_flutter.dart' show Session, User;

import 'supabase_auth_service.dart';

export 'auth_exception.dart' show AuthException;

/// App-facing auth API. Delegates to [SupabaseAuthService].
///
/// UI must validate forms before calling [signIn] or [register].
class AuthService {
  AuthService({SupabaseAuthService? supabaseAuth})
      : _supabaseAuth = supabaseAuth ?? SupabaseAuthService();

  final SupabaseAuthService _supabaseAuth;

  /// Active Supabase session (single source of truth).
  Session? get currentSession => _supabaseAuth.currentSession;

  bool get isSignedIn => _supabaseAuth.isSignedIn;

  Future<void> signIn({
    required String email,
    required String password,
  }) =>
      _supabaseAuth.signIn(email: email, password: password);

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _supabaseAuth.register(
        fullName: fullName,
        email: email,
        password: password,
      );

  Future<void> signOut() => _supabaseAuth.signOut();

  User? getCurrentUser() => _supabaseAuth.getCurrentUser();
}
