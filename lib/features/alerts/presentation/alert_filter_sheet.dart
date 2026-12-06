import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../machines/application/machines_controller.dart';
import '../application/alerts_controller.dart';

Future<void> showAlertFilterSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const AlertFilterSheet(),
    );

class AlertFilterSheet extends ConsumerStatefulWidget {
  const AlertFilterSheet({super.key});

  @override
  ConsumerState<AlertFilterSheet> createState() => _AlertFilterSheetState();
}

class _AlertFilterSheetState extends ConsumerState<AlertFilterSheet> {
  late AlertQuery _q = ref.read(alertQueryProvider);

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final r = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
      initialDateRange: _q.from == null
          ? null
          : DateTimeRange(start: _q.from!, end: _q.to ?? now),
    );
    if (r != null) {
      setState(
        () => _q = _q.copyWith(
          from: r.start,
          to: DateTime(r.end.year, r.end.month, r.end.day, 23, 59, 59),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final machines =
        ref.watch(machinesListProvider).value?.items ?? const <Machine>[];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Filter alerts', style: AppText.title),
            const SizedBox(height: AppSpacing.lg),
            const Text('Status', style: AppText.subtitle),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final s in AlertStatus.values)
                  FilterChip(
                    label: Text(s.label),
                    selected: _q.statuses.contains(s),
                    onSelected: (v) => setState(
                      () => _q = _q.copyWith(
                        statuses: v
                            ? {..._q.statuses, s}
                            : ({..._q.statuses}..remove(s)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const Text('Severity', style: AppText.subtitle),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final s in AlertSeverity.values)
                  FilterChip(
                    label: Text(s.label),
                    selected: _q.severities.contains(s),
                    onSelected: (v) => setState(
                      () => _q = _q.copyWith(
                        severities: v
                            ? {..._q.severities, s}
                            : ({..._q.severities}..remove(s)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            DropdownButtonFormField<String?>(
              isExpanded: true,
              initialValue: _q.machineId,
              decoration: const InputDecoration(labelText: 'Machine'),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('All machines'),
                ),
                for (final m in machines)
                  DropdownMenuItem<String?>(value: m.id, child: Text(m.name)),
              ],
              onChanged: (v) => setState(() => _q = _q.copyWith(machineId: v)),
            ),
            const SizedBox(height: AppSpacing.lg),
            OutlinedButton.icon(
              onPressed: _pickRange,
              icon: const Icon(Icons.date_range_outlined),
              label: Text(
                _q.from == null
                    ? 'Any date'
                    : '${Fmt.date(_q.from!)} - ${Fmt.date(_q.to ?? DateTime.now())}',
              ),
            ),
            if (_q.from != null)
              TextButton(
                onPressed: () =>
                    setState(() => _q = _q.copyWith(from: null, to: null)),
                child: const Text('Clear dates'),
              ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ref.read(alertQueryProvider.notifier).clear();
                      Navigator.pop(context);
                    },
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      ref.read(alertQueryProvider.notifier).apply(_q);
                      Navigator.pop(context);
                    },
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
