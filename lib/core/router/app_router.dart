import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/alerts/presentation/alert_detail_screen.dart';
import '../../features/alerts/presentation/alerts_screen.dart';
import '../../features/auth/application/auth_controller.dart';
import '../../features/auth/presentation/check_email_screen.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/lock_screen.dart';
import '../../features/auth/presentation/pending_approval_screen.dart';
import '../../features/auth/presentation/request_access_screen.dart';
import '../../features/auth/presentation/reset_password_screen.dart';
import '../../features/auth/presentation/sign_in_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/machines/presentation/machine_detail_screen.dart';
import '../../features/machines/presentation/machines_screen.dart';
import '../../features/nodes/presentation/node_detail_screen.dart';
import '../../features/nodes/presentation/nodes_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/settings/data/settings_repository.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/shell/presentation/main_shell.dart';
import '../../features/shell/presentation/more_screen.dart';
import '../../features/users/presentation/audit_log_screen.dart';
import '../../features/users/presentation/users_screen.dart';
import '../domain/permissions.dart';
import '../widgets/async_states.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Screens reachable while signed out.
const publicPaths = {
  '/sign-in',
  '/request-access',
  '/check-email',
  '/forgot-password',
};

/// Deep links that work signed in or out.
const linkPaths = {'/verify-email', '/reset-password', '/set-password'};

/// Auth-flow screens an authenticated user is moved away from.
const _authFlowPaths = {
  '/splash',
  '/lock',
  '/pending-approval',
  ...publicPaths,
};

const _adminPrefixes = ['/users', '/settings'];

class _AuthRefresh extends ChangeNotifier {
  void ping() => notifyListeners();
}

/// Pure redirect rule (unit-testable).
String? authRedirect({
  required AuthState auth,
  required Uri uri,
  String? intended,
}) {
  final loc = uri.path;
  if (linkPaths.contains(loc)) return null;
  switch (auth.status) {
    case AuthStatus.unknown:
      return loc == '/splash' ? null : '/splash';
    case AuthStatus.unauthenticated:
      return publicPaths.contains(loc) ? null : '/sign-in';
    case AuthStatus.pendingApproval:
      return loc == '/pending-approval' ? null : '/pending-approval';
    case AuthStatus.authenticated:
      if (auth.locked) return loc == '/lock' ? null : '/lock';
      if (_authFlowPaths.contains(loc)) {
        return auth.returnTo ?? intended ?? '/dashboard';
      }
      final adminOnly = _adminPrefixes.any((p) => loc.startsWith(p));
      if (adminOnly && !Permissions(auth.user).isAdmin) return '/forbidden';
      return null;
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefresh();
  ref.listen(authControllerProvider, (_, _) => refresh.ping());
  ref.onDispose(refresh.dispose);
  String? intended;

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final ctrl = ref.read(authControllerProvider.notifier);
      final auth = ref.read(authControllerProvider);
      final loc = state.uri.path;
      // Remember a deep link opened before the session was ready.
      if (!auth.isAuthenticated &&
          !_authFlowPaths.contains(loc) &&
          !linkPaths.contains(loc) &&
          loc != '/forbidden') {
        intended = state.uri.toString();
      }
      final target = authRedirect(
        auth: auth,
        uri: state.uri,
        intended: intended,
      );
      if (auth.isAuthenticated && !auth.locked) {
        if (target != null && _authFlowPaths.contains(loc)) {
          intended = null;
          scheduleMicrotask(ctrl.consumeReturnTo);
        } else if (target == null) {
          ctrl.currentLocation = state.uri.toString();
        }
      }
      return target;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInScreen()),
      GoRoute(
        path: '/request-access',
        builder: (_, _) => const RequestAccessScreen(),
      ),
      GoRoute(
        path: '/check-email',
        builder: (_, s) =>
            CheckEmailScreen(email: s.uri.queryParameters['email'] ?? ''),
      ),
      GoRoute(
        path: '/verify-email',
        builder: (_, s) =>
            VerifyEmailScreen(token: s.uri.queryParameters['token'] ?? ''),
      ),
      GoRoute(
        path: '/pending-approval',
        builder: (_, _) => const PendingApprovalScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (_, s) =>
            ResetPasswordScreen(token: s.uri.queryParameters['token'] ?? ''),
      ),
      GoRoute(
        path: '/set-password',
        builder: (_, s) => ResetPasswordScreen(
          token: s.uri.queryParameters['token'] ?? '',
          welcome: true,
        ),
      ),
      GoRoute(path: '/lock', builder: (_, _) => const LockScreen()),
      GoRoute(
        path: '/forbidden',
        builder: (_, _) => Scaffold(
          appBar: AppBar(title: const Text('No access')),
          body: const ForbiddenView(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => MainShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (_, _) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/machines',
                builder: (_, _) => const MachinesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/alerts', builder: (_, _) => const AlertsScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/nodes', builder: (_, _) => const NodesScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/more', builder: (_, _) => const MoreScreen()),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/machine/:id',
        builder: (_, s) => MachineDetailScreen(id: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/alert/:id',
        builder: (_, s) => AlertDetailScreen(id: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/node/:id',
        builder: (_, s) => NodeDetailScreen(id: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: '/reports', builder: (_, _) => const ReportsScreen()),
      GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
      GoRoute(path: '/users', builder: (_, _) => const UsersScreen()),
      GoRoute(path: '/users/audit', builder: (_, _) => const AuditLogScreen()),
      GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
      GoRoute(
        path: '/settings/:section',
        builder: (_, s) {
          final section = SettingsSection.values
              .where((x) => x.name == s.pathParameters['section'])
              .firstOrNull;
          return section == null
              ? const SettingsScreen()
              : SettingsSectionScreen(section: section);
        },
      ),
    ],
  );
});
