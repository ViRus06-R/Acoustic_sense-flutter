import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/providers.dart';
import '../../../core/utils/format.dart';
import '../data/settings_repository.dart';

final orgSettingsProvider =
    AsyncNotifierProvider<OrgSettingsController, OrgSettings>(
      OrgSettingsController.new,
    );

class OrgSettingsController extends AsyncNotifier<OrgSettings> {
  @override
  Future<OrgSettings> build() => ref.read(settingsRepositoryProvider).get();

  /// Validates on the server; throws ApiException with field errors.
  Future<void> save(OrgSettings s, SettingsSection section) async {
    final saved = await ref.read(settingsRepositoryProvider).save(s, section);
    state = AsyncData(saved);
    if (section == SettingsSection.general) {
      Fmt.setTimezone(saved.general.timezone);
    }
  }
}

final brokerStatusProvider = FutureProvider.autoDispose<BrokerStatus>(
  (ref) => ref.read(settingsRepositoryProvider).brokerStatus(),
);

/// Notification matrix readable by every role.
final notificationMatrixProvider = FutureProvider<NotificationMatrix>((
  ref,
) async {
  try {
    return await ref.read(settingsRepositoryProvider).notificationMatrix();
  } catch (_) {
    return const NotificationMatrix();
  }
});

final siteAdminProvider = Provider<SiteAdmin>((ref) => SiteAdmin(ref));

class SiteAdmin {
  SiteAdmin(this.ref);
  final Ref ref;

  Future<void> _run(Future<void> Function() f) async {
    await f();
    ref.invalidate(sitesProvider);
  }

  Future<void> createSite(String name) =>
      _run(() => ref.read(sitesRepositoryProvider).createSite(name));
  Future<void> renameSite(String id, String name) =>
      _run(() => ref.read(sitesRepositoryProvider).renameSite(id, name));
  Future<void> archiveSite(String id) =>
      _run(() => ref.read(sitesRepositoryProvider).archiveSite(id));
  Future<void> addLine(String siteId, String name) =>
      _run(() => ref.read(sitesRepositoryProvider).addLine(siteId, name));
  Future<void> renameLine(String id, String name) =>
      _run(() => ref.read(sitesRepositoryProvider).renameLine(id, name));
  Future<void> archiveLine(String id) =>
      _run(() => ref.read(sitesRepositoryProvider).archiveLine(id));
}
