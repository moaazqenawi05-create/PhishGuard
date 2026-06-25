/// Thrown when sign-in, registration, or sign-out fails.
class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}
