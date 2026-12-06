import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/domain/permissions.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/status_pill.dart';
import '../../auth/application/auth_controller.dart';
import '../application/machines_controller.dart';
import 'machine_form_sheet.dart';
import 'widgets/machine_card.dart';

class MachinesScreen extends ConsumerStatefulWidget {
  const MachinesScreen({super.key});

  @override
  ConsumerState<MachinesScreen> createState() => _MachinesScreenState();
}

class _MachinesScreenState extends ConsumerState<MachinesScreen> {
  final _search = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _search.text = ref.read(machineQueryProvider).search;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String v) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => ref.read(machineQueryProvider.notifier).setSearch(v),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = ref.watch(machineQueryProvider);
    final list = ref.watch(machinesListProvider);
    final compact = ref.watch(machinesCompactProvider);
    final perms = Permissions(ref.watch(currentUserProvider));
    final notifier = ref.read(machinesListProvider.notifier);

    // Keep the field in sync when the query is changed elsewhere (KPI taps).
    ref.listen<String>(machineQueryProvider.select((q) => q.search), (_, s) {
      if (_search.text != s) _search.text = s;
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: perms.canAddMachine
          ? FloatingActionButton(
              heroTag: null,
              tooltip: 'Add machine',
              onPressed: () => showMachineForm(context),
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.sm,
              0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _search,
                    onChanged: _onSearch,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search machines or nodes',
                      prefixIcon: const Icon(Icons.search),
                      isDense: true,
                      suffixIcon: q.search.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _search.clear();
                                ref
                                    .read(machineQueryProvider.notifier)
                                    .setSearch('');
                              },
                            ),
                    ),
                  ),
                ),
                PopupMenuButton<MachineSort>(
                  tooltip: 'Sort by ${q.sort.label}',
                  icon: const Icon(Icons.sort_rounded),
                  initialValue: q.sort,
                  onSelected: ref.read(machineQueryProvider.notifier).setSort,
                  itemBuilder: (_) => [
                    for (final s in MachineSort.values)
                      CheckedPopupMenuItem(
                        value: s,
                        checked: s == q.sort,
                        child: Text(s.label),
                      ),
                  ],
                ),
                IconButton(
                  tooltip: compact ? 'Show as cards' : 'Show as compact list',
                  icon: Icon(
                    compact
                        ? Icons.view_agenda_outlined
                        : Icons.view_list_rounded,
                  ),
                  onPressed: ref.read(machinesCompactProvider.notifier).toggle,
                ),
              ],
            ),
          ),
          _FilterBar(query: q),
          Expanded(
            child: Refreshable(
              onRefresh: notifier.refresh,
              child: list.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: true,
                loading: () => SkeletonList(itemHeight: compact ? 56 : 110),
                error: (e, _) => ScrollableFill(
                  child: ErrorState(error: e, onRetry: notifier.refresh),
                ),
                data: (page) {
                  if (page.items.isEmpty) {
                    return ScrollableFill(
                      child: EmptyState(
                        icon: Icons.precision_manufacturing_outlined,
                        title: q.hasFilters
                            ? 'No machines match these filters'
                            : 'No machines yet',
                        message: q.hasFilters
                            ? 'Try removing a filter or changing the search.'
                            : 'Machines appear here once an administrator adds them.',
                        actionLabel: q.hasFilters ? 'Clear filters' : null,
                        onAction: q.hasFilters
                            ? () {
                                _search.clear();
                                ref.read(machineQueryProvider.notifier).clear();
                              }
                            : null,
                      ),
                    );
                  }
                  return NotificationListener<ScrollNotification>(
                    onNotification: (n) {
                      if (n.metrics.extentAfter < 400) notifier.loadMore();
                      return false;
                    },
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        96,
                      ),
                      itemCount: page.items.length + 1,
                      separatorBuilder: (_, _) => SizedBox(
                        height: compact ? AppSpacing.sm : AppSpacing.md,
                      ),
                      itemBuilder: (context, i) {
                        if (i == page.items.length) {
                          return _ListFooter(
                            shown: page.items.length,
                            total: page.total,
                            loading: page.loadingMore,
                            error: page.loadMoreError,
                            onRetry: notifier.loadMore,
                          );
                        }
                        final m = page.items[i];
                        return compact
                            ? MachineTile(key: ValueKey(m.id), machine: m)
                            : MachineCard(key: ValueKey(m.id), machine: m);
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({
    required this.shown,
    required this.total,
    required this.loading,
    required this.error,
    required this.onRetry,
  });
  final int shown;
  final int total;
  final bool loading;
  final Object? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (error != null) {
      return Center(
        child: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Could not load more. Retry'),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Text(
        'Showing $shown of $total',
        textAlign: TextAlign.center,
        style: AppText.caption,
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.query});
  final MachineQuery query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.read(machineQueryProvider.notifier);
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final lines = [
      for (final s in sites)
        if (query.scope.siteId == null || s.id == query.scope.siteId)
          ...s.lines,
    ];
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        children: [
          for (final s in MachineStatus.values) ...[
            FilterChip(
              avatar: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: machineTone(s).color,
                  shape: BoxShape.circle,
                ),
              ),
              label: Text(s.label),
              selected: query.statuses.contains(s),
              showCheckmark: false,
              onSelected: (_) => n.toggleStatus(s),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          _MultiSelectChip<MachineType>(
            label: 'Type',
            options: MachineType.values,
            labelOf: (t) => t.label,
            selected: query.types,
            onToggle: n.toggleType,
          ),
          const SizedBox(width: AppSpacing.sm),
          if (lines.isNotEmpty)
            _MultiSelectChip<String>(
              label: 'Line',
              options: [for (final l in lines) l.id],
              labelOf: (id) => lines.firstWhere((l) => l.id == id).name,
              selected: query.lineIds,
              onToggle: n.toggleLine,
            ),
          if (query.hasFilters) ...[
            const SizedBox(width: AppSpacing.sm),
            ActionChip(
              avatar: const Icon(Icons.close, size: 16),
              label: const Text('Clear'),
              onPressed: n.clear,
            ),
          ],
        ],
      ),
    );
  }
}

class _MultiSelectChip<T> extends StatelessWidget {
  const _MultiSelectChip({
    required this.label,
    required this.options,
    required this.labelOf,
    required this.selected,
    required this.onToggle,
  });

  final String label;
  final List<T> options;
  final String Function(T) labelOf;
  final Set<T> selected;
  final ValueChanged<T> onToggle;

  @override
  Widget build(BuildContext context) {
    final text = selected.isEmpty
        ? label
        : selected.length == 1
        ? labelOf(selected.first)
        : '$label (${selected.length})';
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text(text), const Icon(Icons.arrow_drop_down, size: 18)],
      ),
      selected: selected.isNotEmpty,
      showCheckmark: false,
      onSelected: (_) => showModalBottomSheet<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setState) => SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    0,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: Text(
                    'Filter by ${label.toLowerCase()}',
                    style: AppText.title,
                  ),
                ),
                for (final o in options)
                  CheckboxListTile(
                    value: selected.contains(o),
                    title: Text(labelOf(o)),
                    onChanged: (_) {
                      onToggle(o);
                      setState(() {});
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
