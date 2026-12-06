import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';
import '../../../core/providers.dart';

final userSearchProvider = NotifierProvider<UserSearch, String>(UserSearch.new);

class UserSearch extends Notifier<String> {
  @override
  String build() => '';
  void set(String v) => state = v;
}

final usersProvider = FutureProvider<List<AppUser>>((ref) {
  final q = ref.watch(userSearchProvider);
  return ref.read(usersRepositoryProvider).list(search: q);
});

final accessRequestsProvider = FutureProvider<List<AppUser>>(
  (ref) => ref.read(usersRepositoryProvider).accessRequests(),
);

/// All active users (for last-admin checks).
final allUsersProvider = FutureProvider<List<AppUser>>(
  (ref) => ref.read(usersRepositoryProvider).list(),
);

final userActionsProvider = Provider<UserActions>((ref) => UserActions(ref));

class UserActions {
  UserActions(this.ref);
  final Ref ref;

  void _refresh() {
    ref.invalidate(usersProvider);
    ref.invalidate(allUsersProvider);
    ref.invalidate(accessRequestsProvider);
  }

  Future<AppUser> create(UserDraft d) async {
    final u = await ref.read(usersRepositoryProvider).create(d);
    _refresh();
    return u;
  }

  Future<AppUser> update(String id, UserDraft d) async {
    final u = await ref.read(usersRepositoryProvider).update(id, d);
    _refresh();
    return u;
  }

  Future<void> sendReset(String id) =>
      ref.read(usersRepositoryProvider).sendPasswordReset(id);

  Future<void> setEnabled(String id, bool enabled) async {
    await ref.read(usersRepositoryProvider).setEnabled(id, enabled);
    _refresh();
  }

  Future<void> unlock(String id) async {
    await ref.read(usersRepositoryProvider).unlock(id);
    _refresh();
  }

  Future<void> approve(
    String id, {
    required UserRole role,
    required List<String> siteIds,
    required NotifyVia notifyVia,
  }) async {
    await ref
        .read(usersRepositoryProvider)
        .approve(id, role: role, siteIds: siteIds, notifyVia: notifyVia);
    _refresh();
  }

  Future<void> reject(String id, String? reason) async {
    await ref.read(usersRepositoryProvider).reject(id, reason: reason);
    _refresh();
  }
}

final auditQueryProvider = NotifierProvider<AuditQueryController, AuditQuery>(
  AuditQueryController.new,
);

class AuditQueryController extends Notifier<AuditQuery> {
  @override
  AuditQuery build() => const AuditQuery();
  void set(AuditQuery q) => state = q;
}

final auditProvider = FutureProvider<Paged<AuditEntry>>((ref) {
  final q = ref.watch(auditQueryProvider);
  return ref.read(usersRepositoryProvider).audit(q, pageSize: 100);
});
