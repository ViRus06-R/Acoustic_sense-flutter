import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/models/admin_models.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../application/settings_controller.dart';
import '../data/settings_repository.dart';

const _sectionIcons = {
  SettingsSection.general: Icons.apartment_outlined,
  SettingsSection.sites: Icons.factory_outlined,
  SettingsSection.detection: Icons.graphic_eq_rounded,
  SettingsSection.notifications: Icons.notifications_active_outlined,
  SettingsSection.security: Icons.shield_outlined,
  SettingsSection.broker: Icons.hub_outlined,
  SettingsSection.retention: Icons.inventory_2_outlined,
};

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final s in SettingsSection.values)
                ListTile(
                  leading: Icon(_sectionIcons[s]),
                  title: Text(s.title),
                  subtitle: Text(s.subtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/settings/${s.name}'),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

class SettingsSectionScreen extends ConsumerWidget {
  const SettingsSectionScreen({super.key, required this.section});
  final SettingsSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Widget body = switch (section) {
      SettingsSection.sites => const _SitesSection(),
      SettingsSection.broker => const _BrokerSection(),
      _ => AsyncBody<OrgSettings>(
        value: ref.watch(orgSettingsProvider),
        onRetry: () => ref.invalidate(orgSettingsProvider),
        data: (s) => _SettingsForm(section: section, initial: s),
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(section.title)),
      body: body,
    );
  }
}

// ---------------------------------------------------------------- forms

class _SettingsForm extends ConsumerStatefulWidget {
  const _SettingsForm({required this.section, required this.initial});
  final SettingsSection section;
  final OrgSettings initial;

  @override
  ConsumerState<_SettingsForm> createState() => _SettingsFormState();
}

class _SettingsFormState extends ConsumerState<_SettingsForm> {
  final _form = GlobalKey<FormState>();
  late OrgSettings _s = widget.initial;
  Map<String, String> _errors = {};
  bool _busy = false;

  late final _org = TextEditingController(text: _s.general.organisation);
  late final _k = TextEditingController(text: '${_s.detection.k}');
  late final _windows = TextEditingController(
    text: '${_s.detection.persistenceWindows}',
  );
  late final _hbTimeout = TextEditingController(
    text: '${_s.detection.heartbeatTimeoutS}',
  );
  late final _minLen = TextEditingController(
    text: '${_s.security.passwordPolicy.minLength}',
  );
  late final _lockAttempts = TextEditingController(
    text: '${_s.security.lockoutAttempts}',
  );
  late final _lockMinutes = TextEditingController(
    text: '${_s.security.lockoutMinutes}',
  );
  late final _session = TextEditingController(
    text: '${_s.security.sessionTimeoutMinutes}',
  );
  late final _retention = TextEditingController(
    text: '${_s.retention.retentionDays}',
  );

  @override
  void dispose() {
    for (final c in [
      _org,
      _k,
      _windows,
      _hbTimeout,
      _minLen,
      _lockAttempts,
      _lockMinutes,
      _session,
      _retention,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  OrgSettings _collect() => _s.copyWith(
    general: _s.general.copyWith(organisation: _org.text.trim()),
    detection: _s.detection.copyWith(
      k: double.tryParse(_k.text.trim()) ?? _s.detection.k,
      persistenceWindows:
          int.tryParse(_windows.text.trim()) ?? _s.detection.persistenceWindows,
      heartbeatTimeoutS:
          int.tryParse(_hbTimeout.text.trim()) ??
          _s.detection.heartbeatTimeoutS,
    ),
    security: _s.security.copyWith(
      passwordPolicy: _s.security.passwordPolicy.copyWith(
        minLength:
            int.tryParse(_minLen.text.trim()) ??
            _s.security.passwordPolicy.minLength,
      ),
      lockoutAttempts:
          int.tryParse(_lockAttempts.text.trim()) ??
          _s.security.lockoutAttempts,
      lockoutMinutes:
          int.tryParse(_lockMinutes.text.trim()) ?? _s.security.lockoutMinutes,
      sessionTimeoutMinutes:
          int.tryParse(_session.text.trim()) ??
          _s.security.sessionTimeoutMinutes,
    ),
    retention: _s.retention.copyWith(
      retentionDays:
          int.tryParse(_retention.text.trim()) ?? _s.retention.retentionDays,
    ),
  );

  Future<void> _save() async {
    setState(() => _errors = {});
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      final next = _collect();
      await ref.read(orgSettingsProvider.notifier).save(next, widget.section);
      _s = next;
      showAppMessage('${widget.section.title} saved.', tone: Tone.success);
    } catch (e) {
      final err = ApiException.from(e);
      setState(() => _errors = err.fieldErrors);
      showAppMessage(
        err.fieldErrors.isEmpty
            ? err.message
            : 'Please fix the highlighted fields.',
        tone: Tone.danger,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _purge() async {
    final ok = await typeToConfirmDialog(
      context,
      title: 'Purge old data?',
      message:
          'Permanently deletes resolved alerts and maintenance records older than ${_s.retention.retentionDays} days. This cannot be undone.',
      word: 'PURGE',
      confirmLabel: 'Purge',
    );
    if (!ok) return;
    try {
      final removed = await ref
          .read(settingsRepositoryProvider)
          .purge(confirm: 'PURGE', olderThanDays: _s.retention.retentionDays);
      showAppMessage('Purged $removed records.', tone: Tone.success);
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  Widget _int(
    TextEditingController c,
    String label,
    String key,
    int min,
    int max,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
    child: TextFormField(
      controller: c,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, errorText: _errors[key]),
      validator: (v) => Validators.intInRange(v, min, max, field: label),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final fields = switch (widget.section) {
      SettingsSection.general => [
        TextFormField(
          controller: _org,
          decoration: InputDecoration(
            labelText: 'Organisation',
            errorText: _errors['organisation'],
          ),
          validator: (v) => Validators.required(v, 'Organisation'),
        ),
        const SizedBox(height: AppSpacing.lg),
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: _s.general.timezone,
          decoration: const InputDecoration(labelText: 'Timezone'),
          items: [
            for (final tz in const [
              'Asia/Karachi',
              'Asia/Dubai',
              'Asia/Kolkata',
              'Asia/Riyadh',
              'Europe/London',
              'UTC',
            ])
              DropdownMenuItem(value: tz, child: Text(tz)),
          ],
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              general: _s.general.copyWith(timezone: v ?? 'Asia/Karachi'),
            ),
          ),
        ),
      ],
      SettingsSection.detection => [
        DropdownButtonFormField<ThresholdMethod>(
          isExpanded: true,
          initialValue: _s.detection.thresholdMethod,
          decoration: const InputDecoration(labelText: 'Threshold method'),
          items: [
            for (final m in ThresholdMethod.values)
              DropdownMenuItem(value: m, child: Text(m.label)),
          ],
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              detection: _s.detection.copyWith(thresholdMethod: v!),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextFormField(
          controller: _k,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'k (standard deviations)',
            errorText: _errors['k'],
          ),
          validator: (v) => Validators.doubleInRange(v, 1, 10, field: 'k'),
        ),
        const SizedBox(height: AppSpacing.lg),
        _int(_windows, 'Persistence windows', 'persistenceWindows', 1, 20),
        _int(
          _hbTimeout,
          'Heartbeat timeout (s)',
          'heartbeatTimeoutS',
          30,
          3600,
        ),
        DropdownButtonFormField<WarningRule>(
          isExpanded: true,
          initialValue: _s.detection.warningRule,
          decoration: const InputDecoration(labelText: 'Warning rule'),
          items: [
            for (final r in WarningRule.values)
              DropdownMenuItem(value: r, child: Text(r.label)),
          ],
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              detection: _s.detection.copyWith(warningRule: v!),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const Text(
          'Anomaly = score above threshold for the persistence windows in a row. '
          'Offline = no heartbeat within the timeout.',
          style: AppText.caption,
        ),
      ],
      SettingsSection.notifications => [_matrix()],
      SettingsSection.security => [
        _int(_minLen, 'Minimum password length', 'minLength', 8, 64),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Require an uppercase letter'),
          value: _s.security.passwordPolicy.requireUpper,
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              security: _s.security.copyWith(
                passwordPolicy: _s.security.passwordPolicy.copyWith(
                  requireUpper: v,
                ),
              ),
            ),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Require a number'),
          value: _s.security.passwordPolicy.requireNumber,
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              security: _s.security.copyWith(
                passwordPolicy: _s.security.passwordPolicy.copyWith(
                  requireNumber: v,
                ),
              ),
            ),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Require a symbol'),
          value: _s.security.passwordPolicy.requireSymbol,
          onChanged: (v) => setState(
            () => _s = _s.copyWith(
              security: _s.security.copyWith(
                passwordPolicy: _s.security.passwordPolicy.copyWith(
                  requireSymbol: v,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _int(
          _lockAttempts,
          'Lock after failed attempts',
          'lockoutAttempts',
          3,
          20,
        ),
        _int(_lockMinutes, 'Lockout duration (min)', 'lockoutMinutes', 1, 1440),
        _int(
          _session,
          'Session timeout (min)',
          'sessionTimeoutMinutes',
          5,
          720,
        ),
        const Text('Self-registration', style: AppText.subtitle),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<SelfRegistration>(
          segments: [
            for (final m in SelfRegistration.values)
              ButtonSegment(
                value: m,
                label: Text(m.label, textAlign: TextAlign.center),
              ),
          ],
          selected: {_s.security.selfRegistration},
          onSelectionChanged: (v) => setState(
            () => _s = _s.copyWith(
              security: _s.security.copyWith(selfRegistration: v.first),
            ),
          ),
        ),
      ],
      SettingsSection.retention => [
        _int(_retention, 'Keep data for (days)', 'retentionDays', 30, 3650),
        const Text(
          'Older resolved alerts and maintenance records are removed automatically by the server.',
          style: AppText.caption,
        ),
        const SizedBox(height: AppSpacing.xl),
        const ErrorBox('Danger zone: purging deletes data permanently.'),
        const SizedBox(height: AppSpacing.md),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.dangerDark,
          ),
          onPressed: _purge,
          icon: const Icon(Icons.delete_forever_outlined),
          label: const Text('Purge data older than retention'),
        ),
      ],
      SettingsSection.sites || SettingsSection.broker => const <Widget>[],
    };
    return Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: fields,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _matrix() {
    final m = _s.notifications;
    Widget cell(AlertSeverity sev, String channel, bool value) => Semantics(
      label: '${sev.label} via $channel',
      child: Checkbox(
        value: value,
        onChanged: (v) {
          final cs = m.forSeverity(sev);
          final next = switch (channel) {
            'In-app' => cs.copyWith(inApp: v ?? false),
            'Push' => cs.copyWith(push: v ?? false),
            _ => cs.copyWith(email: v ?? false),
          };
          setState(
            () => _s = _s.copyWith(
              notifications: switch (sev) {
                AlertSeverity.anomaly => m.copyWith(anomaly: next),
                AlertSeverity.warning => m.copyWith(warning: next),
                AlertSeverity.offline => m.copyWith(offline: next),
              },
            ),
          );
        },
      ),
    );
    return Table(
      columnWidths: const {0: FlexColumnWidth(1.4)},
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        const TableRow(
          children: [
            SizedBox(),
            Center(child: Text('In-app', style: AppText.label)),
            Center(child: Text('Push', style: AppText.label)),
            Center(child: Text('Email', style: AppText.label)),
          ],
        ),
        for (final sev in AlertSeverity.values)
          TableRow(
            children: [
              Text(sev.label, style: AppText.body),
              cell(sev, 'In-app', m.forSeverity(sev).inApp),
              cell(sev, 'Push', m.forSeverity(sev).push),
              cell(sev, 'Email', m.forSeverity(sev).email),
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------- sites

class _SitesSection extends ConsumerWidget {
  const _SitesSection();

  Future<String?> _name(
    BuildContext context,
    String title, [
    String? initial,
  ]) async {
    final c = TextEditingController(text: initial);
    final key = GlobalKey<FormState>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title, style: AppText.title),
        content: Form(
          key: key,
          child: TextFormField(
            controller: c,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Name'),
            validator: (v) => Validators.required(v, 'Name'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (key.currentState?.validate() ?? false) {
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    final v = c.text.trim();
    c.dispose();
    return ok == true ? v : null;
  }

  Future<void> _run(Future<void> Function() f, String ok) async {
    try {
      await f();
      showAppMessage(ok, tone: Tone.success);
    } catch (e) {
      final err = ApiException.from(e);
      showAppMessage(
        err.fieldErrors.values.firstOrNull ?? err.message,
        tone: Tone.danger,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final admin = ref.read(siteAdminProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () async {
          final n = await _name(context, 'Add site');
          if (n != null) await _run(() => admin.createSite(n), 'Site added.');
        },
        icon: const Icon(Icons.add),
        label: const Text('Add site'),
      ),
      body: AsyncBody<List<Site>>(
        value: ref.watch(sitesProvider),
        onRetry: () => ref.invalidate(sitesProvider),
        data: (sites) => ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            96,
          ),
          children: [
            for (final s in sites) ...[
              AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(s.name, style: AppText.subtitle)),
                        PopupMenuButton<String>(
                          tooltip: 'Site actions',
                          onSelected: (v) async {
                            switch (v) {
                              case 'rename':
                                final n = await _name(
                                  context,
                                  'Rename site',
                                  s.name,
                                );
                                if (n != null) {
                                  await _run(
                                    () => admin.renameSite(s.id, n),
                                    'Site renamed.',
                                  );
                                }
                              case 'line':
                                final n = await _name(
                                  context,
                                  'Add line to ${s.name}',
                                );
                                if (n != null) {
                                  await _run(
                                    () => admin.addLine(s.id, n),
                                    'Line added.',
                                  );
                                }
                              case 'archive':
                                if (context.mounted &&
                                    await confirmDialog(
                                      context,
                                      title: 'Archive ${s.name}?',
                                      message: 'Archived sites are hidden. Machines must be moved first.',
                                      confirmLabel: 'Archive',
                                      destructive: true,
                                    )) {
                                  await _run(
                                    () => admin.archiveSite(s.id),
                                    'Site archived.',
                                  );
                                }
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'rename',
                              child: Text('Rename'),
                            ),
                            PopupMenuItem(
                              value: 'line',
                              child: Text('Add line'),
                            ),
                            PopupMenuItem(
                              value: 'archive',
                              child: Text('Archive'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    for (final l in s.lines)
                      ListTile(
                        contentPadding: const EdgeInsets.only(
                          left: AppSpacing.md,
                        ),
                        leading: const Icon(Icons.linear_scale_rounded),
                        title: Text(l.name),
                        trailing: PopupMenuButton<String>(
                          tooltip: 'Line actions',
                          onSelected: (v) async {
                            if (v == 'rename') {
                              final n = await _name(
                                context,
                                'Rename line',
                                l.name,
                              );
                              if (n != null) {
                                await _run(
                                  () => admin.renameLine(l.id, n),
                                  'Line renamed.',
                                );
                              }
                            } else {
                              await _run(
                                () => admin.archiveLine(l.id),
                                'Line archived.',
                              );
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'rename',
                              child: Text('Rename'),
                            ),
                            PopupMenuItem(
                              value: 'archive',
                              child: Text('Archive'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- broker

class _BrokerSection extends ConsumerStatefulWidget {
  const _BrokerSection();

  @override
  ConsumerState<_BrokerSection> createState() => _BrokerSectionState();
}

class _BrokerSectionState extends ConsumerState<_BrokerSection> {
  BrokerStatus? _tested;
  bool _testing = false;

  Future<void> _test() async {
    setState(() => _testing = true);
    try {
      final s = await ref.read(settingsRepositoryProvider).testBroker();
      setState(() => _tested = s);
      showAppMessage(
        s.connected
            ? 'Broker reachable (${s.latencyMs ?? '-'} ms).'
            : 'Broker not reachable.',
        tone: s.connected ? Tone.success : Tone.danger,
      );
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  @override
  Widget build(BuildContext context) => AsyncBody<BrokerStatus>(
    value: ref.watch(brokerStatusProvider),
    onRetry: () => ref.invalidate(brokerStatusProvider),
    data: (b) {
      final s = _tested ?? b;
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppCard(
            child: Column(
              children: [
                InfoRow(
                  'Connection',
                  s.connected ? 'Connected' : 'Disconnected',
                ),
                InfoRow('Host', s.host),
                InfoRow('Uptime', Fmt.uptime(s.uptimeSec)),
                InfoRow('Nodes online', '${s.nodesOnline} of ${s.nodesTotal}'),
                if (s.latencyMs != null)
                  InfoRow('Last test latency', '${s.latencyMs} ms'),
                if (s.checkedAt != null)
                  InfoRow('Checked', Fmt.timeSec(s.checkedAt!)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Text(
            'Read-only. The app never connects to the broker and never holds broker credentials; the backend runs this check.',
            style: AppText.caption,
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: _testing ? null : _test,
            icon: const Icon(Icons.network_check_rounded),
            label: const Text('Test connection'),
          ),
        ],
      );
    },
  );
}
