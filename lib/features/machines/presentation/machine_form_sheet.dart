import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/application/site_scope.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../../nodes/application/nodes_controller.dart';
import '../application/machines_controller.dart';

/// Add (machine == null) or edit a machine. Admin only.
Future<void> showMachineForm(BuildContext context, {Machine? machine}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => MachineFormSheet(machine: machine),
    );

class MachineFormSheet extends ConsumerStatefulWidget {
  const MachineFormSheet({super.key, this.machine});
  final Machine? machine;

  @override
  ConsumerState<MachineFormSheet> createState() => _MachineFormSheetState();
}

class _MachineFormSheetState extends ConsumerState<MachineFormSheet> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.machine?.name);
  late final _notes = TextEditingController(text: widget.machine?.notes);
  late MachineType _type = widget.machine?.type ?? MachineType.pump;
  late String? _siteId = widget.machine?.siteId;
  late String? _lineId = widget.machine?.lineId;
  late String? _nodeId = widget.machine?.nodeId;
  bool _busy = false;
  Map<String, String> _errors = {};
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _errors = {};
      _error = null;
    });
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    final draft = MachineDraft(
      name: _name.text.trim(),
      type: _type,
      siteId: _siteId!,
      lineId: _lineId!,
      nodeId: _nodeId,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    );
    try {
      if (widget.machine == null) {
        await ref.read(machinesListProvider.notifier).create(draft);
      } else {
        await ref
            .read(machineDetailProvider(widget.machine!.id).notifier)
            .save(draft);
      }
      if (!mounted) return;
      Navigator.pop(context);
      showAppMessage(
        widget.machine == null ? 'Machine added.' : 'Machine updated.',
        tone: Tone.success,
      );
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
    final site = sites.where((s) => s.id == _siteId).firstOrNull;
    final lines = site?.lines ?? const <Line>[];
    if (_lineId != null && !lines.any((l) => l.id == _lineId)) _lineId = null;
    _lineId ??= lines.firstOrNull?.id;
    final nodes =
        ref.watch(nodesListProvider).value?.nodes ?? const <EdgeNode>[];
    final freeNodes = nodes
        .where((n) => n.machineId == null || n.id == widget.machine?.nodeId)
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
                Text(
                  widget.machine == null ? 'Add machine' : 'Edit machine',
                  style: AppText.title,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'e.g. Pump P-105',
                    errorText: _errors['name'],
                  ),
                  validator: (v) => Validators.required(v, 'Name'),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<MachineType>(
                  isExpanded: true,
                  initialValue: _type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: [
                    for (final t in MachineType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (v) => setState(() => _type = v ?? _type),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: _siteId,
                  decoration: InputDecoration(
                    labelText: 'Site',
                    errorText: _errors['siteId'],
                  ),
                  items: [
                    for (final s in sites)
                      DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ],
                  validator: (v) => v == null ? 'Choose a site.' : null,
                  onChanged: (v) => setState(() {
                    _siteId = v;
                    _lineId = null;
                  }),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  key: ValueKey('line-$_siteId'),
                  initialValue: _lineId,
                  decoration: InputDecoration(
                    labelText: 'Line',
                    errorText: _errors['lineId'],
                  ),
                  items: [
                    for (final l in lines)
                      DropdownMenuItem(value: l.id, child: Text(l.name)),
                  ],
                  validator: (v) => v == null ? 'Choose a line.' : null,
                  onChanged: (v) => setState(() => _lineId = v),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<String?>(
                  isExpanded: true,
                  initialValue: _nodeId,
                  decoration: InputDecoration(
                    labelText: 'Assigned node (optional)',
                    errorText: _errors['nodeId'],
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('None'),
                    ),
                    for (final n in freeNodes)
                      DropdownMenuItem<String?>(value: n.id, child: Text(n.id)),
                  ],
                  onChanged: (v) => setState(() => _nodeId = v),
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _notes,
                  maxLines: 3,
                  maxLength: 500,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    alignLabelWithHint: true,
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  ErrorBox(_error!),
                ],
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: _busy ? null : _save,
                  child: Text(
                    widget.machine == null ? 'Add machine' : 'Save changes',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
