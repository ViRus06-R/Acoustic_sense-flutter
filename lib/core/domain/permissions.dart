import '../models/models.dart';

/// Role-based capabilities. The UI hides or disables actions with these, and
/// the server remains the source of truth (403 is handled separately).
class Permissions {
  const Permissions(this.user);

  final AppUser? user;

  UserRole? get role => user?.role;
  bool get isAdmin => role == UserRole.admin;
  bool get isEngineer => role == UserRole.engineer;
  bool get isViewer => role == UserRole.viewer || user == null;

  bool get _operator => isAdmin || isEngineer;

  // Alerts
  bool get canAcknowledge => _operator;
  bool get canAssign => _operator;
  bool get canResolve => _operator;

  // Exports and reports are read-only actions: every role may use them.
  bool get canExport => user != null;
  bool get canGenerateReports => user != null;

  // Nodes
  bool get canRequestRecalibration => _operator;
  bool get canEditNodeConfig => _operator;
  bool get canRegisterNode => isAdmin;
  bool get canRotateCredentials => isAdmin;
  bool get canDecommissionNode => isAdmin;

  // Machines
  bool get canAddMachine => isAdmin;
  bool get canEditMachine => isAdmin;
  bool get canArchiveMachine => isAdmin;

  // Administration
  bool get canManageUsers => isAdmin;
  bool get canManageSettings => isAdmin;
  bool get canViewAudit => isAdmin;

  /// Admins see every site; others only their assigned ones.
  bool canAccessSite(String siteId) =>
      isAdmin || (user?.siteIds.contains(siteId) ?? false);
}

/// Reason a user-management action is not allowed, or null when allowed.
/// Enforces: the last remaining Admin cannot be demoted or disabled, and
/// nobody can disable themselves.
String? userActionBlockReason({
  required AppUser actor,
  required AppUser target,
  required List<AppUser> allUsers,
  required UserAction action,
  UserRole? newRole,
}) {
  final activeAdmins = allUsers
      .where((u) => u.role == UserRole.admin && u.status == UserStatus.active)
      .length;
  final targetIsLastAdmin =
      target.role == UserRole.admin &&
      target.status == UserStatus.active &&
      activeAdmins <= 1;

  switch (action) {
    case UserAction.disable:
      if (actor.id == target.id) return 'You cannot disable your own account.';
      if (targetIsLastAdmin) {
        return 'This is the last active Admin. Promote another user to Admin first.';
      }
    case UserAction.changeRole:
      if (newRole != null && newRole != UserRole.admin && targetIsLastAdmin) {
        return 'The last remaining Admin cannot be demoted.';
      }
    case UserAction.enable:
    case UserAction.unlock:
    case UserAction.resetPassword:
      break;
  }
  return null;
}

enum UserAction { disable, enable, unlock, resetPassword, changeRole }
