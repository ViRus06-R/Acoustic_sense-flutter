import '../../../core/mock/mock_gateway.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/network/api_client.dart';

enum SettingsSection {
  general,
  sites,
  detection,
  notifications,
  security,
  broker,
  retention,
}

extension SettingsSectionX on SettingsSection {
  String get title => switch (this) {
    SettingsSection.general => 'General',
    SettingsSection.sites => 'Sites and lines',
    SettingsSection.detection => 'Detection defaults',
    SettingsSection.notifications => 'Notifications',
    SettingsSection.security => 'Security',
    SettingsSection.broker => 'Broker status',
    SettingsSection.retention => 'Data retention',
  };
  String get subtitle => switch (this) {
    SettingsSection.general => 'Organisation and timezone',
    SettingsSection.sites => 'Add, rename and archive sites and lines',
    SettingsSection.detection =>
      'Threshold method, k, persistence, heartbeat timeout',
    SettingsSection.notifications => 'Severity × channel matrix',
    SettingsSection.security =>
      'Password policy, lockout, session timeout, sign-up mode',
    SettingsSection.broker => 'MQTT broker connection (read-only)',
    SettingsSection.retention => 'How long data is kept; purge',
  };
}

abstract class SettingsRepository {
  Future<OrgSettings> get();
  Future<OrgSettings> save(OrgSettings settings, SettingsSection section);

  /// Readable by every role so push/in-app alerts respect the matrix.
  Future<NotificationMatrix> notificationMatrix();
  Future<BrokerStatus> brokerStatus();
  Future<BrokerStatus> testBroker();

  /// Destructive: requires the literal confirmation text "PURGE".
  Future<int> purge({required String confirm, required int olderThanDays});
}

class ApiSettingsRepository implements SettingsRepository {
  ApiSettingsRepository(this.api);
  final ApiClient api;

  @override
  Future<OrgSettings> get() =>
      api.get('/api/settings', parse: (d) => OrgSettings.fromJson(asMap(d)));

  @override
  Future<OrgSettings> save(OrgSettings s, SettingsSection section) {
    final json = s.toJson();
    final body = switch (section) {
      SettingsSection.general => json['general'],
      SettingsSection.detection => json['detection'],
      SettingsSection.notifications => json['notifications'],
      SettingsSection.security => json['security'],
      SettingsSection.retention => json['retention'],
      SettingsSection.sites || SettingsSection.broker => json,
    };
    return api.put(
      '/api/settings/${section.name}',
      body: body,
      parse: (d) => OrgSettings.fromJson(asMap(d)),
    );
  }

  @override
  Future<NotificationMatrix> notificationMatrix() => api.get(
    '/api/settings/notifications',
    parse: (d) => NotificationMatrix.fromJson(asMap(d)),
  );

  @override
  Future<BrokerStatus> brokerStatus() => api.get(
    '/api/settings/broker-status',
    parse: (d) => BrokerStatus.fromJson(asMap(d)),
  );

  @override
  Future<BrokerStatus> testBroker() => api.post(
    '/api/settings/broker-status/test',
    parse: (d) => BrokerStatus.fromJson(asMap(d)),
  );

  @override
  Future<int> purge({required String confirm, required int olderThanDays}) =>
      api.post(
        '/api/settings/retention/purge',
        body: {'confirm': confirm, 'olderThanDays': olderThanDays},
        parse: (d) => (asMap(d)['removed'] as num?)?.toInt() ?? 0,
      );
}

class MockSettingsRepository implements SettingsRepository {
  MockSettingsRepository(this.gw);
  final MockGateway gw;

  @override
  Future<OrgSettings> get() => gw.call(gw.backend.settings);

  @override
  Future<OrgSettings> save(OrgSettings s, SettingsSection section) =>
      gw.call((u) => gw.backend.saveSettings(u, s, section.title));

  @override
  Future<NotificationMatrix> notificationMatrix() =>
      gw.call(gw.backend.notificationMatrix);

  @override
  Future<BrokerStatus> brokerStatus() => gw.call(gw.backend.brokerStatus);

  @override
  Future<BrokerStatus> testBroker() => gw.call(gw.backend.testBroker);

  @override
  Future<int> purge({required String confirm, required int olderThanDays}) =>
      gw.call((u) => gw.backend.purge(u, confirm, olderThanDays));
}
