import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/application/auth_controller.dart';
import '../models/models.dart';
import '../providers.dart';
import 'cached_fetch.dart';

/// Sites and lines the signed-in user can access.
final sitesProvider = FutureProvider<List<Site>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return const [];
  final res = await cachedFetch<List<Site>>(
    ref,
    key: '${user.id}.sites',
    fetch: () => ref.read(sitesRepositoryProvider).sites(),
    encode: (v) => [for (final s in v) s.toJson()],
    decode: (j) => [
      for (final e in (j as List))
        Site.fromJson(Map<String, dynamic>.from(e as Map)),
    ],
  );
  return res.data;
});

/// The site selector chip in the top bar. Remembered between launches.
final siteScopeProvider = NotifierProvider<SiteScopeController, SiteScope>(
  SiteScopeController.new,
);

class SiteScopeController extends Notifier<SiteScope> {
  static const _key = 'site_scope';

  @override
  SiteScope build() {
    final raw = ref.read(keyValueStoreProvider).get(_key);
    if (raw == null) return const SiteScope();
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return SiteScope(
        siteId: m['siteId'] as String?,
        lineId: m['lineId'] as String?,
      );
    } catch (_) {
      return const SiteScope();
    }
  }

  Future<void> select(SiteScope scope) async {
    state = scope;
    await ref
        .read(keyValueStoreProvider)
        .put(
          _key,
          jsonEncode({'siteId': scope.siteId, 'lineId': scope.lineId}),
        );
  }

  /// Drops a remembered selection the user no longer has access to.
  void validate(List<Site> sites) {
    final s = state;
    if (s.siteId == null) return;
    final site = sites.where((x) => x.id == s.siteId).firstOrNull;
    if (site == null) {
      select(const SiteScope());
    } else if (s.lineId != null && !site.lines.any((l) => l.id == s.lineId)) {
      select(SiteScope(siteId: s.siteId));
    }
  }
}

/// Human label for the current scope, e.g. "Wah Plant · Line A".
final siteScopeLabelProvider = Provider<String>((ref) {
  final scope = ref.watch(siteScopeProvider);
  final sites = ref.watch(sitesProvider).value ?? const <Site>[];
  if (scope.siteId == null) return 'All sites';
  final site = sites.where((s) => s.id == scope.siteId).firstOrNull;
  if (site == null) return 'All sites';
  final line = site.lines.where((l) => l.id == scope.lineId).firstOrNull;
  return line == null ? site.name : '${site.name} · ${line.name}';
});
