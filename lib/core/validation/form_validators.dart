/// Reusable form validation helpers for auth and profile fields.
class FormValidators {
  FormValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateFullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Full name is required';
    }
    if (trimmed.length < 2) {
      return 'Enter your full name';
    }
    return null;
  }

  static bool isLoginFormValid(String email, String password) {
    return validateEmail(email) == null && validatePassword(password) == null;
  }

  static bool isSignUpFormValid(
    String fullName,
    String email,
    String password,
  ) {
    return validateFullName(fullName) == null &&
        validateEmail(email) == null &&
        validatePassword(password) == null;
  }
}
