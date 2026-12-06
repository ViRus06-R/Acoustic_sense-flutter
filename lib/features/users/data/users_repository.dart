import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class UsersRepository {
  Future<List<AppUser>> list({String search = ''});
  Future<List<AppUser>> accessRequests();
  Future<AppUser> create(UserDraft draft);
  Future<AppUser> update(String id, UserDraft draft);
  Future<void> sendPasswordReset(String id);
  Future<AppUser> setEnabled(String id, bool enabled);
  Future<AppUser> unlock(String id);
  Future<AppUser> approve(
    String id, {
    required UserRole role,
    required List<String> siteIds,
    required NotifyVia notifyVia,
  });
  Future<void> reject(String id, {String? reason});
  Future<Paged<AuditEntry>> audit(
    AuditQuery query, {
    int page = 1,
    int pageSize = 40,
  });
}

class ApiUsersRepository implements UsersRepository {
  ApiUsersRepository(this.api);
  final ApiClient api;

  @override
  Future<List<AppUser>> list({String search = ''}) => api.get(
    '/api/users',
    query: {'q': search},
    parse: (d) => asList(d, AppUser.fromJson),
  );

  @override
  Future<List<AppUser>> accessRequests() =>
      api.get('/api/users/requests', parse: (d) => asList(d, AppUser.fromJson));

  @override
  Future<AppUser> create(UserDraft d) => api.post(
    '/api/users',
    body: d.toJson(),
    parse: (r) => AppUser.fromJson(asMap(r)),
  );

  @override
  Future<AppUser> update(String id, UserDraft d) => api.patch(
    '/api/users/$id',
    body: d.toJson(),
    parse: (r) => AppUser.fromJson(asMap(r)),
  );

  @override
  Future<void> sendPasswordReset(String id) =>
      api.postVoid('/api/users/$id/password-reset');

  @override
  Future<AppUser> setEnabled(String id, bool enabled) => api.post(
    '/api/users/$id/${enabled ? 'enable' : 'disable'}',
    parse: (d) => AppUser.fromJson(asMap(d)),
  );

  @override
  Future<AppUser> unlock(String id) => api.post(
    '/api/users/$id/unlock',
    parse: (d) => AppUser.fromJson(asMap(d)),
  );

  @override
  Future<AppUser> approve(
    String id, {
    required UserRole role,
    required List<String> siteIds,
    required NotifyVia notifyVia,
  }) => api.post(
    '/api/users/requests/$id/approve',
    body: {
      'role': role.name,
      'siteIds': siteIds,
      'notifyVia': notifyVia == NotifyVia.pushAndEmail
          ? 'push_and_email'
          : notifyVia.name,
    },
    parse: (d) => AppUser.fromJson(asMap(d)),
  );

  @override
  Future<void> reject(String id, {String? reason}) =>
      api.postVoid('/api/users/requests/$id/reject', body: {'reason': reason});

  @override
  Future<Paged<AuditEntry>> audit(
    AuditQuery q, {
    int page = 1,
    int pageSize = 40,
  }) => api.get(
    '/api/audit',
    query: {
      'q': q.search,
      'action': q.action,
      'from': q.from,
      'to': q.to,
      'page': page,
      'pageSize': pageSize,
    },
    parse: (d) => Paged.parse(d, AuditEntry.fromJson),
  );
}

class MockUsersRepository implements UsersRepository {
  MockUsersRepository(this.gw);
  final MockGateway gw;

  @override
  Future<List<AppUser>> list({String search = ''}) =>
      gw.call((u) => gw.backend.users(u, search: search));

  @override
  Future<List<AppUser>> accessRequests() => gw.call(gw.backend.accessRequests);

  @override
  Future<AppUser> create(UserDraft d) =>
      gw.call((u) => gw.backend.createUser(u, d));

  @override
  Future<AppUser> update(String id, UserDraft d) =>
      gw.call((u) => gw.backend.updateUser(u, id, d));

  @override
  Future<void> sendPasswordReset(String id) =>
      gw.call((u) => gw.backend.sendPasswordReset(u, id));

  @override
  Future<AppUser> setEnabled(String id, bool enabled) =>
      gw.call((u) => gw.backend.setUserEnabled(u, id, enabled));

  @override
  Future<AppUser> unlock(String id) =>
      gw.call((u) => gw.backend.unlockUser(u, id));

  @override
  Future<AppUser> approve(
    String id, {
    required UserRole role,
    required List<String> siteIds,
    required NotifyVia notifyVia,
  }) => gw.call((u) => gw.backend.approve(u, id, role, siteIds, notifyVia));

  @override
  Future<void> reject(String id, {String? reason}) =>
      gw.call((u) => gw.backend.reject(u, id, reason));

  @override
  Future<Paged<AuditEntry>> audit(
    AuditQuery q, {
    int page = 1,
    int pageSize = 40,
  }) => gw.call((u) => gw.backend.audit(u, q, page, pageSize));
}
