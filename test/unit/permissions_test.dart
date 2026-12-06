import 'package:acoustic_sense/core/domain/permissions.dart';
import 'package:acoustic_sense/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

AppUser u(
  String id,
  UserRole r, {
  UserStatus s = UserStatus.active,
  List<String> sites = const ['s1'],
}) => AppUser(
  id: id,
  name: id,
  email: '$id@x.io',
  role: r,
  status: s,
  siteIds: sites,
);

void main() {
  group('role-based visibility', () {
    test('Admin can do everything', () {
      final p = Permissions(u('a', UserRole.admin, sites: const []));
      expect(p.canAcknowledge && p.canAssign && p.canResolve, isTrue);
      expect(
        p.canAddMachine && p.canRegisterNode && p.canDecommissionNode,
        isTrue,
      );
      expect(p.canManageUsers && p.canManageSettings && p.canViewAudit, isTrue);
      expect(p.canAccessSite('any-site'), isTrue);
    });

    test('Maintenance Engineer operates alerts and nodes but no admin', () {
      final p = Permissions(u('e', UserRole.engineer));
      expect(p.canAcknowledge && p.canAssign && p.canResolve, isTrue);
      expect(
        p.canExport && p.canRequestRecalibration && p.canEditNodeConfig,
        isTrue,
      );
      expect(
        p.canAddMachine || p.canRegisterNode || p.canRotateCredentials,
        isFalse,
      );
      expect(p.canManageUsers || p.canManageSettings, isFalse);
      expect(p.canAccessSite('s1'), isTrue);
      expect(p.canAccessSite('s2'), isFalse);
    });

    test('Viewer is read-only but can export and generate reports', () {
      final p = Permissions(u('v', UserRole.viewer));
      expect(p.canAcknowledge || p.canAssign || p.canResolve, isFalse);
      expect(p.canRequestRecalibration || p.canEditNodeConfig, isFalse);
      expect(
        p.canAddMachine || p.canManageUsers || p.canManageSettings,
        isFalse,
      );
      expect(p.canExport && p.canGenerateReports, isTrue);
    });

    test('signed out has no capabilities', () {
      const p = Permissions(null);
      expect(p.isViewer, isTrue);
      expect(p.canExport || p.canAcknowledge, isFalse);
    });
  });

  group('last admin and self-disable protection', () {
    final admin = u('admin', UserRole.admin);
    final admin2 = u('admin2', UserRole.admin);
    final eng = u('eng', UserRole.engineer);

    test('nobody can disable themselves', () {
      expect(
        userActionBlockReason(
          actor: admin,
          target: admin,
          allUsers: [admin, admin2, eng],
          action: UserAction.disable,
        ),
        contains('your own account'),
      );
    });

    test('the last active admin cannot be disabled or demoted', () {
      final all = [
        admin,
        eng,
        u('old', UserRole.admin, s: UserStatus.disabled),
      ];
      expect(
        userActionBlockReason(
          actor: eng,
          target: admin,
          allUsers: all,
          action: UserAction.disable,
        ),
        contains('last active Admin'),
      );
      expect(
        userActionBlockReason(
          actor: admin,
          target: admin,
          allUsers: all,
          action: UserAction.changeRole,
          newRole: UserRole.engineer,
        ),
        contains('cannot be demoted'),
      );
    });

    test('with two admins one may be demoted or disabled by the other', () {
      final all = [admin, admin2, eng];
      expect(
        userActionBlockReason(
          actor: admin,
          target: admin2,
          allUsers: all,
          action: UserAction.disable,
        ),
        isNull,
      );
      expect(
        userActionBlockReason(
          actor: admin,
          target: admin2,
          allUsers: all,
          action: UserAction.changeRole,
          newRole: UserRole.viewer,
        ),
        isNull,
      );
    });
  });
}
