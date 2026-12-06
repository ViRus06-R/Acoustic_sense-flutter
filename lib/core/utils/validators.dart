import '../models/admin_models.dart';

/// Client-side form validators. Each returns an error message or null.
abstract final class Validators {
  static final _email = RegExp(
    r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$",
  );

  static String? required(String? v, [String field = 'This field']) =>
      (v == null || v.trim().isEmpty) ? '$field is required.' : null;

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required.';
    if (!_email.hasMatch(v.trim())) return 'Enter a valid email address.';
    return null;
  }

  static String? name(String? v) {
    if (v == null || v.trim().isEmpty) return 'Full name is required.';
    if (v.trim().length < 2) return 'Name is too short.';
    if (v.trim().length > 80) return 'Name must be 80 characters or fewer.';
    return null;
  }

  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    if (!RegExp(r'^\+?[0-9 ()-]{7,20}$').hasMatch(v.trim())) {
      return 'Enter a valid phone number.';
    }
    return null;
  }

  static String? maxLength(String? v, int max) => (v != null && v.length > max)
      ? 'Must be $max characters or fewer.'
      : null;

  static String? intInRange(
    String? v,
    int min,
    int max, {
    bool optional = false,
    String field = 'Value',
  }) {
    if (v == null || v.trim().isEmpty) {
      return optional ? null : '$field is required.';
    }
    final n = int.tryParse(v.trim());
    if (n == null) return 'Enter a whole number.';
    if (n < min || n > max) return '$field must be between $min and $max.';
    return null;
  }

  static String? doubleInRange(
    String? v,
    double min,
    double max, {
    String field = 'Value',
  }) {
    if (v == null || v.trim().isEmpty) return '$field is required.';
    final n = double.tryParse(v.trim());
    if (n == null) return 'Enter a number.';
    if (n < min || n > max) return '$field must be between $min and $max.';
    return null;
  }

  static String? password(String? v, PasswordPolicy policy) {
    if (v == null || v.isEmpty) return 'Password is required.';
    final unmet = PasswordCheck.evaluate(v, policy).where((c) => !c.met);
    if (unmet.isNotEmpty) return 'Password must meet every rule below.';
    return null;
  }

  static String? confirm(String? v, String original) {
    if (v == null || v.isEmpty) return 'Confirm your password.';
    if (v != original) return 'Passwords do not match.';
    return null;
  }

  /// Node ids look like AS-N-007.
  static String? nodeId(String? v) {
    if (v == null || v.trim().isEmpty) return 'Node ID is required.';
    if (!RegExp(r'^AS-N-\d{3,}$').hasMatch(v.trim())) {
      return 'Use the format AS-N-001.';
    }
    return null;
  }
}

class PasswordCheck {
  const PasswordCheck(this.label, this.met);
  final String label;
  final bool met;

  static List<PasswordCheck> evaluate(String v, PasswordPolicy p) => [
    PasswordCheck(
      'At least ${p.minLength} characters',
      v.length >= p.minLength,
    ),
    if (p.requireUpper)
      PasswordCheck('An uppercase letter', RegExp('[A-Z]').hasMatch(v)),
    PasswordCheck('A lowercase letter', RegExp('[a-z]').hasMatch(v)),
    if (p.requireNumber) PasswordCheck('A number', RegExp(r'\d').hasMatch(v)),
    if (p.requireSymbol)
      PasswordCheck(
        'A symbol (e.g. ! @ #)',
        RegExp(r'[^A-Za-z0-9]').hasMatch(v),
      ),
  ];
}

enum PasswordStrength { empty, weak, fair, good, strong }

extension PasswordStrengthX on PasswordStrength {
  String get label => switch (this) {
    PasswordStrength.empty => '',
    PasswordStrength.weak => 'Weak',
    PasswordStrength.fair => 'Fair',
    PasswordStrength.good => 'Good',
    PasswordStrength.strong => 'Strong',
  };
  double get fraction => index / 4;
}

PasswordStrength passwordStrength(String v) {
  if (v.isEmpty) return PasswordStrength.empty;
  var score = 0;
  if (v.length >= 10) score++;
  if (v.length >= 14) score++;
  if (RegExp('[A-Z]').hasMatch(v) && RegExp('[a-z]').hasMatch(v)) score++;
  if (RegExp(r'\d').hasMatch(v)) score++;
  if (RegExp(r'[^A-Za-z0-9]').hasMatch(v)) score++;
  if (v.length < 8) score = score.clamp(0, 1);
  return switch (score) {
    <= 1 => PasswordStrength.weak,
    2 => PasswordStrength.fair,
    3 || 4 => PasswordStrength.good,
    _ => PasswordStrength.strong,
  };
}
