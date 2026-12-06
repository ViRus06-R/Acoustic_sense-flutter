import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/misc_widgets.dart';

/// "Resolve with maintenance record" form. Pure UI + validation; the
/// caller performs the request and may pass back server field errors.
class ResolveForm extends StatefulWidget {
  const ResolveForm({
    super.key,
    required this.onSubmit,
    this.serverErrors = const {},
    this.serverMessage,
    this.busy = false,
  });

  final Future<void> Function(MaintenanceRecord record) onSubmit;
  final Map<String, String> serverErrors;
  final String? serverMessage;
  final bool busy;

  @override
  State<ResolveForm> createState() => _ResolveFormState();
}

class _ResolveFormState extends State<ResolveForm> {
  final _form = GlobalKey<FormState>();
  MaintenanceAction? _action;
  final _notes = TextEditingController();
  final _downtime = TextEditingController();
  final _parts = TextEditingController();
  bool _recalibrate = false;

  @override
  void dispose() {
    _notes.dispose();
    _downtime.dispose();
    _parts.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    String? t(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    await widget.onSubmit(
      MaintenanceRecord(
        action: _action!,
        notes: t(_notes),
        downtimeMinutes: int.tryParse(_downtime.text.trim()),
        parts: t(_parts),
        recalibrateAfterFix: _recalibrate,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.serverErrors;
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<MaintenanceAction>(
            key: const Key('resolve.action'),
            initialValue: _action,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: 'Action taken *',
              errorText: e['action'],
            ),
            items: [
              for (final a in MaintenanceAction.values)
                DropdownMenuItem(value: a, child: Text(a.label)),
            ],
            validator: (v) => v == null ? 'Choose the action taken.' : null,
            onChanged: (v) => setState(() => _action = v),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            key: const Key('resolve.notes'),
            controller: _notes,
            maxLines: 3,
            maxLength: 1000,
            decoration: InputDecoration(
              labelText: 'Notes',
              alignLabelWithHint: true,
              errorText: e['notes'],
            ),
            validator: (v) => Validators.maxLength(v, 1000),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextFormField(
            key: const Key('resolve.downtime'),
            controller: _downtime,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
            ],
            decoration: InputDecoration(
              labelText: 'Downtime (min)',
              errorText: e['downtimeMinutes'],
            ),
            validator: (v) => Validators.intInRange(
              v,
              0,
              10080,
              optional: true,
              field: 'Downtime',
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            key: const Key('resolve.parts'),
            controller: _parts,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: 'Parts used',
              errorText: e['parts'],
            ),
            validator: (v) => Validators.maxLength(v, 200),
          ),
          MergeSemantics(
            child: CheckboxListTile(
              key: const Key('resolve.recalibrate'),
              value: _recalibrate,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Recalibrate threshold after fix',
                style: AppText.body,
              ),
              onChanged: (v) => setState(() => _recalibrate = v ?? false),
            ),
          ),
          if (widget.serverMessage != null) ...[
            ErrorBox(widget.serverMessage!),
            const SizedBox(height: AppSpacing.md),
          ],
          FilledButton.icon(
            key: const Key('resolve.submit'),
            style: FilledButton.styleFrom(backgroundColor: AppColors.success),
            onPressed: widget.busy ? null : _submit,
            icon: const Icon(Icons.task_alt_rounded),
            label: const Text('Mark as resolved'),
          ),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            'Every action is logged with user and time.',
            style: AppText.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
