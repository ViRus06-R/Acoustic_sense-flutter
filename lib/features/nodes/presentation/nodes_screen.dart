import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../auth/application/auth_controller.dart';
import '../../machines/application/machines_controller.dart';
import '../application/nodes_controller.dart';
import 'widgets/node_row.dart';

class NodesScreen extends ConsumerWidget {
  const NodesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(nodesListProvider);
    final summary = ref.watch(nodeSummaryProvider).value;
    final q = ref.watch(nodeQueryProvider);
    final perms = Permissions(ref.watch(currentUserProvider));
    final notifier = ref.read(nodesListProvider.notifier);
    final qn = ref.read(nodeQueryProvider.notifier);

    Widget chip(
      String label,
      int? v, {
      bool selected = false,
      VoidCallback? onTap,
      Color? dot,
    }) => Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: FilterChip(
        avatar: dot == null
            ? null
            : Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
        showCheckmark: false,
        selected: selected,
        label: Text(
          '$label ${v ?? '–'}',
          style: AppText.label.copyWith(
            fontFeatures: AppText.numeric.fontFeatures,
          ),
        ),
        onSelected: onTap == null ? null : (_) => onTap(),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: perms.canRegisterNode
          ? FloatingActionButton.extended(
              heroTag: null,
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const RegisterNodeSheet(),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Register node'),
            )
          : null,
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              children: [
                chip(
                  'Total',
                  summary?.total,
                  selected: q.filterCount == 0,
                  onTap: qn.clear,
                ),
                chip(
                  'Online',
                  summary?.online,
                  dot: AppColors.success,
                  selected: q.statuses.contains(NodeStatus.online),
                  onTap: () => qn.toggleStatus(NodeStatus.online),
                ),
                chip(
                  'Offline',
                  summary?.offline,
                  dot: AppColors.offline,
                  selected: q.statuses.contains(NodeStatus.offline),
                  onTap: () => qn.toggleStatus(NodeStatus.offline),
                ),
                chip(
                  'Degraded',
                  summary?.degraded,
                  dot: AppColors.warning,
                  selected: q.statuses.contains(NodeStatus.degraded),
                  onTap: () => qn.toggleStatus(NodeStatus.degraded),
                ),
                chip(
                  'Offline logs pending',
                  summary?.offlineLogsPending,
                  selected: q.pendingLogsOnly,
                  onTap: () =>
                      qn.apply(q.copyWith(pendingLogsOnly: !q.pendingLogsOnly)),
                ),
                chip(
                  'Firmware outdated',
                  summary?.firmwareOutdated,
                  selected: q.outdatedOnly,
                  onTap: () =>
                      qn.apply(q.copyWith(outdatedOnly: !q.outdatedOnly)),
                ),
                ActionChip(
                  avatar: const Icon(Icons.tune_rounded, size: 16),
                  label: const Text('Filters'),
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => const _NodeFilterSheet(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Refreshable(
              onRefresh: () async {
                ref.invalidate(nodeSummaryProvider);
                await notifier.refresh();
              },
              child: list.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: true,
                loading: () => const SkeletonList(itemHeight: 84),
                error: (e, _) => ScrollableFill(
                  child: ErrorState(error: e, onRetry: notifier.refresh),
                ),
                data: (s) => s.nodes.isEmpty
                    ? ScrollableFill(
                        child: EmptyState(
                          icon: Icons.sensors_off_outlined,
                          title: q.filterCount > 0
                              ? 'No nodes match these filters'
                              : 'No nodes registered',
                          message: q.filterCount > 0
                              ? 'Clear a filter to see more nodes.'
                              : 'Edge nodes appear here once registered by an administrator.',
                          actionLabel: q.filterCount > 0
                              ? 'Clear filters'
                              : null,
                          onAction: q.filterCount > 0 ? qn.clear : null,
                        ),
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          0,
                          AppSpacing.lg,
                          96,
                        ),
                        itemCount: s.nodes.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (_, i) => NodeRow(
                          key: ValueKey(s.nodes[i].id),
                          node: s.nodes[i],
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NodeFilterSheet extends ConsumerWidget {
  const _NodeFilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = ref.watch(nodeQueryProvider);
    final n = ref.read(nodeQueryProvider.notifier);
    final versions = ref.watch(firmwareVersionsProvider).value ?? const [];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Filter nodes', style: AppText.title),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'Site and line follow the selector in the top bar.',
              style: AppText.muted,
            ),
            const SizedBox(height: AppSpacing.lg),
            const Text('Status', style: AppText.subtitle),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final s in NodeStatus.values)
                  FilterChip(
                    label: Text(s.label),
                    selected: q.statuses.contains(s),
                    onSelected: (_) => n.toggleStatus(s),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            DropdownButtonFormField<String?>(
              isExpanded: true,
              initialValue: q.firmware,
              decoration: const InputDecoration(labelText: 'Firmware'),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Any version'),
                ),
                for (final v in versions)
                  DropdownMenuItem<String?>(value: v, child: Text('v$v')),
              ],
              onChanged: (v) => n.apply(q.copyWith(firmware: v)),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Admin: register a node. Credentials are shown once afterwards.
class RegisterNodeSheet extends ConsumerStatefulWidget {
  const RegisterNodeSheet({super.key});

  @override
  ConsumerState<RegisterNodeSheet> createState() => _RegisterNodeSheetState();
}

class _RegisterNodeSheetState extends ConsumerState<RegisterNodeSheet> {
  final _form = GlobalKey<FormState>();
  final _id = TextEditingController(text: 'AS-N-');
  final _mount = TextEditingController();
  String? _siteId;
  String? _lineId;
  String? _machineId;
  bool _busy = false;
  Map<String, String> _errors = {};
  String? _error;

  @override
  void dispose() {
    _id.dispose();
    _mount.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _errors = {};
      _error = null;
    });
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      final creds = await ref
          .read(nodesRepositoryProvider)
          .register(
            NodeDraft(
              id: _id.text.trim().toUpperCase(),
              siteId: _siteId!,
              lineId: _lineId,
              machineId: _machineId,
              mountingNote: _mount.text.trim().isEmpty
                  ? null
                  : _mount.text.trim(),
            ),
          );
      ref.invalidate(nodesListProvider);
      ref.invalidate(nodeSummaryProvider);
      if (!mounted) return;
      final nav = Navigator.of(context);
      final rootContext = nav.context;
      nav.pop();
      if (rootContext.mounted) await showCredentialsDialog(rootContext, creds);
    } catch (e) {
      final err = ApiException.from(e);
      setState(() {
        _errors = err.fieldErrors;
        _error = err.fieldErrors.isEmpty ? err.message : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    _siteId ??= sites.firstOrNull?.id;
    final lines =
        sites.where((s) => s.id == _siteId).firstOrNull?.lines ??
        const <Line>[];
    final machines =
        (ref.watch(machinesListProvider).value?.items ?? const <Machine>[])
            .where(
              (m) =>
                  m.siteId == _siteId &&
                  (_lineId == null || m.lineId == _lineId),
            )
            .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            0,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Register node', style: AppText.title),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _id,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: 'Node ID',
                    errorText: _errors['id'],
                  ),
                  validator: Validators.nodeId,
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: _siteId,
                  decoration: const InputDecoration(labelText: 'Site'),
                  items: [
                    for (final s in sites)
                      DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ],
                  validator: (v) => v == null ? 'Choose a site.' : null,
                  onChanged: (v) => setState(() {
                    _siteId = v;
                    _lineId = null;
                    _machineId = null;
                  }),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String?>(
                  isExpanded: true,
                  key: ValueKey('line-$_siteId'),
                  initialValue: _lineId,
                  decoration: const InputDecoration(
                    labelText: 'Line (optional)',
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('None'),
                    ),
                    for (final l in lines)
                      DropdownMenuItem<String?>(
                        value: l.id,
                        child: Text(l.name),
                      ),
                  ],
                  onChanged: (v) => setState(() {
                    _lineId = v;
                    _machineId = null;
                  }),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String?>(
                  isExpanded: true,
                  key: ValueKey('machine-$_siteId-$_lineId'),
                  initialValue: _machineId,
                  decoration: const InputDecoration(
                    labelText: 'Machine (optional)',
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('Not yet mounted'),
                    ),
                    for (final m in machines)
                      DropdownMenuItem<String?>(
                        value: m.id,
                        child: Text(m.name),
                      ),
                  ],
                  onChanged: (v) => setState(() => _machineId = v),
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _mount,
                  decoration: const InputDecoration(
                    labelText: 'Mounting note (optional)',
                    hintText: 'e.g. mounted on drive-end bearing housing',
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  ErrorBox(_error!),
                ],
                const SizedBox(height: AppSpacing.lg),
                const ErrorBox(
                  'MQTT credentials are generated by the server and shown only once after registering.',
                  tone: Tone.info,
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: _busy ? null : _submit,
                  child: const Text('Register and show credentials'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
