import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/cached_fetch.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../auth/application/auth_controller.dart';

final nodeQueryProvider = NotifierProvider<NodeQueryController, NodeQuery>(
  NodeQueryController.new,
);

class NodeQueryController extends Notifier<NodeQuery> {
  @override
  NodeQuery build() {
    ref.listen<SiteScope>(
      siteScopeProvider,
      (_, s) => state = state.copyWith(scope: s),
    );
    return NodeQuery(scope: ref.read(siteScopeProvider));
  }

  void apply(NodeQuery q) => state = q.copyWith(scope: state.scope);
  void clear() => state = NodeQuery(scope: state.scope);

  void toggleStatus(NodeStatus s) => state = state.copyWith(
    statuses: state.statuses.contains(s)
        ? ({...state.statuses}..remove(s))
        : {...state.statuses, s},
  );
}

class NodesState {
  const NodesState(this.nodes, {this.fromCache = false});
  final List<EdgeNode> nodes;
  final bool fromCache;
}

final nodesListProvider =
    AsyncNotifierProvider<NodesListController, NodesState>(
      NodesListController.new,
    );

class NodesListController extends AsyncNotifier<NodesState> {
  @override
  Future<NodesState> build() async {
    final q = ref.watch(nodeQueryProvider);
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen(_onEvent);
    ref.onDispose(sub.cancel);
    final repo = ref.read(nodesRepositoryProvider);
    if (q.filterCount > 0) return NodesState(await repo.list(q));
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final res = await cachedFetch<List<EdgeNode>>(
      ref,
      key: '$uid.nodes.${q.scope.cacheKey}',
      fetch: () => repo.list(q),
      encode: (l) => [for (final n in l) n.toJson()],
      decode: (j) => [
        for (final e in (j as List))
          EdgeNode.fromJson(Map<String, dynamic>.from(e as Map)),
      ],
    );
    return NodesState(res.data, fromCache: res.fromCache);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  void replace(EdgeNode n) {
    final cur = state.value;
    if (cur == null) return;
    state = AsyncData(
      NodesState([
        for (final x in cur.nodes) x.id == n.id ? n : x,
      ], fromCache: cur.fromCache),
    );
  }

  void _onEvent(RealtimeEvent e) {
    if (e is! NodeUpdated) return;
    final cur = state.value;
    if (cur == null) return;
    final n = cur.nodes.where((x) => x.id == e.nodeId).firstOrNull;
    if (n == null) return;
    replace(
      n.copyWith(
        status: e.status,
        lastHeartbeat: e.lastHeartbeat ?? n.lastHeartbeat,
        rssi: e.rssi ?? n.rssi,
      ),
    );
  }
}

final nodeSummaryProvider = FutureProvider<NodeSummary>((ref) async {
  final scope = ref.watch(siteScopeProvider);
  ref.watch(dataRefreshProvider);
  final uid = ref.watch(currentUserProvider)?.id ?? 'anon';
  final res = await cachedFetch<NodeSummary>(
    ref,
    key: '$uid.nodeSummary.${scope.cacheKey}',
    fetch: () => ref.read(nodesRepositoryProvider).summary(scope),
    encode: (s) => s.toJson(),
    decode: (j) => NodeSummary.fromJson(Map<String, dynamic>.from(j as Map)),
  );
  return res.data;
});

final firmwareVersionsProvider = FutureProvider<List<String>>((ref) async {
  try {
    return await ref.read(nodesRepositoryProvider).firmwareVersions();
  } catch (_) {
    return const [];
  }
});

final nodeDetailProvider = AsyncNotifierProvider.autoDispose
    .family<NodeDetailController, EdgeNode, String>(NodeDetailController.new);

class NodeDetailController extends AsyncNotifier<EdgeNode> {
  NodeDetailController(this.id);
  final String id;

  @override
  Future<EdgeNode> build() async {
    ref.watch(dataRefreshProvider);
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final res = await cachedFetch<EdgeNode>(
      ref,
      key: '$uid.node.$id',
      fetch: () => ref.read(nodesRepositoryProvider).get(id),
      encode: (n) => n.toJson(),
      decode: (j) => EdgeNode.fromJson(Map<String, dynamic>.from(j as Map)),
    );
    return res.data;
  }

  Future<void> updateConfig(NodeConfig c) async {
    final n = await ref.read(nodesRepositoryProvider).updateConfig(id, c);
    _set(n);
  }

  Future<void> requestRecalibration() async {
    final n = await ref.read(nodesRepositoryProvider).requestRecalibration(id);
    _set(n);
  }

  Future<NodeCredentials> rotateCredentials() =>
      ref.read(nodesRepositoryProvider).rotateCredentials(id);

  Future<void> decommission() async {
    await ref.read(nodesRepositoryProvider).decommission(id);
    ref.invalidate(nodesListProvider);
    ref.invalidate(nodeSummaryProvider);
  }

  void _set(EdgeNode n) {
    state = AsyncData(n);
    ref.read(nodesListProvider.notifier).replace(n);
  }
}

final nodeMetricsProvider = FutureProvider.autoDispose
    .family<List<NodeMetricPoint>, (String, TimeRange)>(
      (ref, a) => ref.read(nodesRepositoryProvider).metrics(a.$1, a.$2),
    );

final nodeSyncHistoryProvider = FutureProvider.autoDispose
    .family<List<OfflineSyncEntry>, String>(
      (ref, id) => ref.read(nodesRepositoryProvider).syncHistory(id),
    );

final nodeEventsProvider = FutureProvider.autoDispose
    .family<List<Alert>, String>((ref, id) async {
      final p = await ref
          .read(alertsRepositoryProvider)
          .list(AlertQuery(nodeId: id), pageSize: 10);
      return p.items;
    });
