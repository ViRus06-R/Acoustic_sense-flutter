import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/admin_models.dart';
import '../../../core/models/auth_models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';

/// Password policy used by sign-up / reset forms (falls back to defaults).
final passwordPolicyProvider = FutureProvider<PasswordPolicy>((ref) async {
  try {
    return await ref.read(authRepositoryProvider).passwordPolicy();
  } catch (_) {
    return const PasswordPolicy();
  }
});

final publicSitesProvider = FutureProvider<List<PublicSite>>((ref) async {
  try {
    return await ref.read(authRepositoryProvider).publicSites();
  } catch (_) {
    return const [];
  }
});

/// What the sign-in screen should show for a failed attempt.
sealed class SignInFailure {
  const SignInFailure();
}

class InvalidCredentials extends SignInFailure {
  const InvalidCredentials(this.attemptsLeft);
  final int? attemptsLeft;

  String get message => attemptsLeft == null
      ? 'Invalid email or password.'
      : 'Invalid email or password. $attemptsLeft attempt${attemptsLeft == 1 ? '' : 's'} left before lock.';
}

class AccountLocked extends SignInFailure {
  const AccountLocked(this.retryAfter);
  final Duration retryAfter;
}

class PendingApproval extends SignInFailure {
  const PendingApproval({this.name, this.submittedAt});
  final String? name;
  final DateTime? submittedAt;
}

class AccountBlocked extends SignInFailure {
  const AccountBlocked(this.message);
  final String message;
}

class GenericFailure extends SignInFailure {
  const GenericFailure(this.message);
  final String message;
}

SignInFailure signInFailureFrom(Object error) {
  final e = ApiException.from(error);
  switch (e.code) {
    case 'invalid_credentials':
      return InvalidCredentials((e.data['attemptsLeft'] as num?)?.toInt());
    case 'account_locked':
      final s = (e.data['retryAfterSeconds'] as num?)?.toInt() ?? 900;
      return AccountLocked(Duration(seconds: s));
    case 'pending_approval':
      return PendingApproval(
        name: e.data['name'] as String?,
        submittedAt: DateTime.tryParse('${e.data['submittedAt']}'),
      );
    case 'account_rejected':
      return AccountBlocked(e.message);
    case 'account_disabled':
      return AccountBlocked(e.message);
    case 'email_unverified':
      return const AccountBlocked(
        'Please verify your email first. Check your inbox for the link.',
      );
  }
  if (e.kind == ApiErrorKind.unauthorized) {
    return const InvalidCredentials(null);
  }
  if (e.kind == ApiErrorKind.locked) {
    final s = (e.data['retryAfterSeconds'] as num?)?.toInt() ?? 900;
    return AccountLocked(Duration(seconds: s));
  }
  return GenericFailure(e.message);
}
