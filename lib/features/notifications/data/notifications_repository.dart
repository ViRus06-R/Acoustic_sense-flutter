import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';

abstract class NotificationsRepository {
  static const pageSize = 30;

  Future<Paged<AppNotification>> list({
    int page = 1,
    int pageSize = NotificationsRepository.pageSize,
  });
  Future<int> unreadCount();
  Future<void> markRead(String id);
  Future<void> markAllRead();
}

class ApiNotificationsRepository implements NotificationsRepository {
  ApiNotificationsRepository(this.api);
  final ApiClient api;

  @override
  Future<Paged<AppNotification>> list({
    int page = 1,
    int pageSize = NotificationsRepository.pageSize,
  }) => api.get(
    '/api/notifications',
    query: {'page': page, 'pageSize': pageSize},
    parse: (d) => Paged.parse(d, AppNotification.fromJson),
  );

  @override
  Future<int> unreadCount() => api.get(
    '/api/notifications/unread-count',
    parse: (d) => (asMap(d)['unread'] as num).toInt(),
  );

  @override
  Future<void> markRead(String id) =>
      api.postVoid('/api/notifications/$id/read');

  @override
  Future<void> markAllRead() => api.postVoid('/api/notifications/read-all');
}

class MockNotificationsRepository implements NotificationsRepository {
  MockNotificationsRepository(this.gw);
  final MockGateway gw;

  @override
  Future<Paged<AppNotification>> list({
    int page = 1,
    int pageSize = NotificationsRepository.pageSize,
  }) => gw.call((u) => gw.backend.notifications(u, page, pageSize));

  @override
  Future<int> unreadCount() => gw.call(gw.backend.unreadCount);

  @override
  Future<void> markRead(String id) =>
      gw.call((u) => gw.backend.markRead(u, id));

  @override
  Future<void> markAllRead() => gw.call(gw.backend.markAllRead);
}
