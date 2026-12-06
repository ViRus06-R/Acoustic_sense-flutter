import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/async_states.dart';
import '../application/users_controller.dart';

const _actionFilters = {
  null: 'All actions',
  'auth': 'Sign-in and passwords',
  'alert': 'Alerts',
  'user': 'Users',
  'node': 'Nodes',
  'machine': 'Machines',
  'settings': 'Settings',
  'report': 'Reports',
  'data': 'Data retention',
};

/// Read-only audit log with filters.
class AuditLogScreen extends ConsumerStatefulWidget {
  const AuditLogScreen({super.key});

  @override
  ConsumerState<AuditLogScreen> createState() => _AuditLogScreenState();
}

class _AuditLogScreenState extends ConsumerState<AuditLogScreen> {
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = ref.watch(auditQueryProvider);
    final value = ref.watch(auditProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Audit log')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search person or target',
                    prefixIcon: Icon(Icons.search),
                    isDense: true,
                  ),
                  onChanged: (v) {
                    _debounce?.cancel();
                    _debounce = Timer(
                      const Duration(milliseconds: 300),
                      () => ref
                          .read(auditQueryProvider.notifier)
                          .set(q.copyWith(search: v)),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String?>(
                  isExpanded: true,
                  initialValue: q.action,
                  isDense: true,
                  decoration: const InputDecoration(labelText: 'Action'),
                  items: [
                    for (final e in _actionFilters.entries)
                      DropdownMenuItem<String?>(
                        value: e.key,
                        child: Text(e.value),
                      ),
                  ],
                  onChanged: (v) => ref
                      .read(auditQueryProvider.notifier)
                      .set(q.copyWith(action: v)),
                ),
              ],
            ),
          ),
          Expanded(
            child: Refreshable(
              onRefresh: () async => ref.invalidate(auditProvider),
              child: value.when(
                loading: () => const SkeletonList(itemHeight: 56),
                error: (e, _) => ScrollableFill(
                  child: ErrorState(
                    error: e,
                    onRetry: () => ref.invalidate(auditProvider),
                  ),
                ),
                data: (page) => page.items.isEmpty
                    ? const ScrollableFill(
                        child: EmptyState(
                          icon: Icons.history_toggle_off,
                          title: 'No matching entries',
                        ),
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: page.items.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final e = page.items[i];
                          return ListTile(
                            title: Text('${e.actorName} · ${e.action}'),
                            subtitle: Text(
                              [
                                e.target,
                                if (e.detail != null) e.detail!,
                              ].join(' · '),
                            ),
                            trailing: Text(
                              Fmt.dateTime(e.at),
                              style: AppText.caption,
                            ),
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
