import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;

import '../core/validation/form_validators.dart';
import 'auth_exception.dart';

/// Supabase Auth implementation (sign-in, sign-up, sign-out, session).
class SupabaseAuthService {
  SupabaseAuthService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  GoTrueClient get _auth => _client.auth;

  /// Active session — single source of truth for auth state.
  Session? get currentSession => _auth.currentSession;

  bool get isSignedIn => currentSession != null;

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    _assertLoginInput(email, password);

    try {
      await _auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
    } catch (error) {
      throw AuthException(
        _mapError(error, fallback: 'Invalid email or password'),
      );
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _assertSignUpInput(fullName, email, password);

    final trimmedEmail = email.trim();

    try {
      final response = await _auth.signUp(
        email: trimmedEmail,
        password: password,
        data: {'full_name': fullName.trim()},
      );

      // Confirm email is OFF: session should be present. If not, sign in immediately.
      if (response.session == null) {
        await _auth.signInWithPassword(
          email: trimmedEmail,
          password: password,
        );
      }
    } catch (error) {
      throw AuthException(
        _mapError(error, fallback: 'Registration failed. Please try again.'),
      );
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (error) {
      throw AuthException(
        _mapError(error, fallback: 'Could not sign out. Please try again.'),
      );
    }
  }

  User? getCurrentUser() => _auth.currentUser;

  void _assertLoginInput(String email, String password) {
    if (FormValidators.validateEmail(email) != null ||
        FormValidators.validatePassword(password) != null) {
      throw AuthException('Invalid email or password.');
    }
  }

  void _assertSignUpInput(String fullName, String email, String password) {
    if (FormValidators.validateFullName(fullName) != null ||
        FormValidators.validateEmail(email) != null ||
        FormValidators.validatePassword(password) != null) {
      throw AuthException('Invalid registration details.');
    }
  }

  String _mapError(Object error, {required String fallback}) {
    final message = error.toString();
    const prefix = 'AuthException(message: ';
    if (message.startsWith(prefix) && message.endsWith(')')) {
      return message.substring(prefix.length, message.length - 1);
    }
    if (message.contains('Invalid login credentials')) {
      return 'Invalid email or password';
    }
    if (message.contains('User already registered')) {
      return 'An account with this email already exists. Try signing in.';
    }
    if (message.contains('Password should be at least') ||
        message.contains('weak password') ||
        message.contains('WeakPassword')) {
      return 'Password is too weak. Use at least 6 characters with mixed characters.';
    }
    if (message.contains('Unable to validate email')) {
      return 'Enter a valid email address.';
    }
    if (message.contains('Signup is disabled')) {
      return 'Registration is currently disabled. Contact support.';
    }
    if (message.isNotEmpty && message != 'Exception') {
      return message;
    }
    return fallback;
  }
}
