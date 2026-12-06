import 'package:flutter/foundation.dart';

/// Minimal logger. Release builds drop debug output entirely and every
/// message is scrubbed of tokens, passwords and full email addresses.
abstract final class Log {
  static final _bearer = RegExp(r'(Bearer\s+)[A-Za-z0-9\-._~+/]+=*');
  static final _jsonSecret = RegExp(
    r'("?(?:access_?token|refresh_?token|accessToken|refreshToken|password|token|secret)"?\s*[:=]\s*)"?[^",\s}]+"?',
    caseSensitive: false,
  );
  static final _email = RegExp(
    r'([A-Za-z0-9._%+-])[A-Za-z0-9._%+-]*@([A-Za-z0-9.-]+\.[A-Za-z]{2,})',
  );

  static String redact(String input) => input
      .replaceAllMapped(_bearer, (m) => '${m[1]}***')
      .replaceAllMapped(_jsonSecret, (m) => '${m[1]}***')
      .replaceAllMapped(_email, (m) => '${m[1]}***@${m[2]}');

  static void d(String message) {
    if (kReleaseMode) return;
    debugPrint('[AS] ${redact(message)}');
  }

  static void w(String message, [Object? error]) {
    if (kReleaseMode) return;
    final e = error == null ? '' : ' | ${redact(error.toString())}';
    debugPrint('[AS][warn] ${redact(message)}$e');
  }
}
