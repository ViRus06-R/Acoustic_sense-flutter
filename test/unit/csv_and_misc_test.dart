import 'package:acoustic_sense/core/config/app_config.dart';
import 'package:acoustic_sense/core/models/models.dart';
import 'package:acoustic_sense/core/network/api_exception.dart';
import 'package:acoustic_sense/core/router/app_router.dart';
import 'package:acoustic_sense/core/utils/csv_builder.dart';
import 'package:acoustic_sense/core/utils/format.dart';
import 'package:acoustic_sense/core/utils/log.dart';
import 'package:acoustic_sense/features/auth/application/auth_controller.dart';
import 'package:acoustic_sense/features/auth/application/auth_forms.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CsvBuilder', () {
    test('header and rows with CRLF', () {
      expect(
        CsvBuilder.build(
          ['a', 'b'],
          [
            [1, 'x'],
          ],
        ),
        'a,b\r\n1,x',
      );
    });

    test('escapes commas, quotes and newlines', () {
      final csv = CsvBuilder.build(
        ['Notes'],
        [
          ['Replaced bearing, realigned'],
          ['Said "ok"'],
          ['line1\nline2'],
        ],
      );
      expect(
        csv,
        'Notes\r\n"Replaced bearing, realigned"\r\n"Said ""ok"""\r\n"line1\nline2"',
      );
    });

    test('neutralises spreadsheet formulas but keeps negative numbers', () {
      final csv = CsvBuilder.build(
        ['v'],
        [
          ['=HYPERLINK("x")'],
          ['+1'],
          ['@cmd'],
          ['-67'],
          [-67],
          ['-x'],
        ],
      );
      final lines = csv.split('\r\n');
      expect(lines[1], '"\'=HYPERLINK(""x"")"');
      expect(lines[2], "'+1");
      expect(lines[3], "'@cmd");
      expect(lines[4], '-67');
      expect(lines[5], '-67');
      expect(lines[6], "'-x");
    });

    test('nulls become empty cells', () {
      expect(
        CsvBuilder.build(
          ['a', 'b'],
          [
            [null, 'z'],
          ],
        ),
        'a,b\r\n,z',
      );
    });
  });

  group('formatting', () {
    test('scores always show 3 decimals', () {
      expect(Fmt.score(0.071), '0.071');
      expect(Fmt.score(0.1), '0.100');
      expect(Fmt.thr(0.045), 'thr 0.045');
    });

    test('times are shown in Asia/Karachi (UTC+5)', () {
      Fmt.setTimezone('Asia/Karachi');
      expect(Fmt.time(DateTime.utc(2026, 12, 5, 5, 42)), '10:42');
    });

    test('mm:ss countdown', () {
      expect(Fmt.mmss(const Duration(minutes: 14, seconds: 5)), '14:05');
    });
  });

  group('log redaction', () {
    test('removes tokens, passwords and full emails', () {
      final out = Log.redact(
        'Authorization: Bearer abc.def.ghi {"password":"S3cret!","refreshToken":"rt-123"} user hamza.ranjha@plant.com',
      );
      expect(out, isNot(contains('abc.def.ghi')));
      expect(out, isNot(contains('S3cret!')));
      expect(out, isNot(contains('rt-123')));
      expect(out, isNot(contains('hamza.ranjha@')));
      expect(out, contains('h***@plant.com'));
    });
  });

  group('config', () {
    test('MOCK until an API base URL is configured', () {
      expect(
        const AppConfig(apiBaseUrl: '', forceMock: false).mode,
        AppMode.mock,
      );
      expect(
        const AppConfig(
          apiBaseUrl: 'http://10.0.2.2:8000',
          forceMock: false,
        ).mode,
        AppMode.live,
      );
      expect(
        const AppConfig(apiBaseUrl: 'https://x', forceMock: true).mode,
        AppMode.mock,
      );
    });

    test('release builds require HTTPS', () {
      const c = AppConfig(apiBaseUrl: 'http://10.0.2.2:8000', forceMock: false);
      expect(c.validate(releaseMode: false), isNull);
      expect(c.validate(releaseMode: true), contains('HTTPS'));
      expect(
        const AppConfig(
          apiBaseUrl: 'https://api.x.io',
          forceMock: false,
        ).validate(releaseMode: true),
        isNull,
      );
    });

    test('realtime URI follows scheme', () {
      expect(
        const AppConfig(
          apiBaseUrl: 'https://api.x.io',
          forceMock: false,
        ).realtimeUri().toString(),
        'wss://api.x.io/api/realtime',
      );
    });
  });

  group('sign-in failure mapping', () {
    test('invalid credentials with attempts left', () {
      final f = signInFailureFrom(
        const ApiException(
          ApiErrorKind.unauthorized,
          code: 'invalid_credentials',
          data: {'attemptsLeft': 2},
        ),
      );
      expect(
        (f as InvalidCredentials).message,
        'Invalid email or password. 2 attempts left before lock.',
      );
    });

    test('locked, pending, disabled', () {
      expect(
        signInFailureFrom(
          const ApiException(
            ApiErrorKind.locked,
            code: 'account_locked',
            data: {'retryAfterSeconds': 90},
          ),
        ),
        isA<AccountLocked>().having((l) => l.retryAfter.inSeconds, 's', 90),
      );
      expect(
        signInFailureFrom(
          const ApiException(ApiErrorKind.forbidden, code: 'pending_approval'),
        ),
        isA<PendingApproval>(),
      );
      expect(
        signInFailureFrom(
          const ApiException(ApiErrorKind.forbidden, code: 'account_disabled'),
        ),
        isA<AccountBlocked>(),
      );
    });
  });

  group('route guards', () {
    const admin = AppUser(
      id: 'a',
      name: 'A',
      email: 'a@x.io',
      role: UserRole.admin,
    );
    const viewer = AppUser(
      id: 'v',
      name: 'V',
      email: 'v@x.io',
      role: UserRole.viewer,
    );
    Uri u(String p) => Uri.parse(p);

    test('signed out users go to sign-in except public and link pages', () {
      const s = AuthState(status: AuthStatus.unauthenticated);
      expect(authRedirect(auth: s, uri: u('/dashboard')), '/sign-in');
      expect(authRedirect(auth: s, uri: u('/request-access')), isNull);
      expect(authRedirect(auth: s, uri: u('/reset-password?token=t')), isNull);
    });

    test('admin-only screens show no-access for other roles', () {
      const v = AuthState(status: AuthStatus.authenticated, user: viewer);
      const a = AuthState(status: AuthStatus.authenticated, user: admin);
      expect(authRedirect(auth: v, uri: u('/users')), '/forbidden');
      expect(authRedirect(auth: v, uri: u('/settings/security')), '/forbidden');
      expect(authRedirect(auth: a, uri: u('/users')), isNull);
    });

    test('after re-login the previous screen is restored', () {
      const s = AuthState(
        status: AuthStatus.authenticated,
        user: viewer,
        returnTo: '/alert/A-2311',
      );
      expect(authRedirect(auth: s, uri: u('/sign-in')), '/alert/A-2311');
    });

    test('biometric lock and pending approval', () {
      const locked = AuthState(
        status: AuthStatus.authenticated,
        user: viewer,
        locked: true,
      );
      expect(authRedirect(auth: locked, uri: u('/dashboard')), '/lock');
      const pending = AuthState(status: AuthStatus.pendingApproval);
      expect(
        authRedirect(auth: pending, uri: u('/dashboard')),
        '/pending-approval',
      );
    });
  });
}
