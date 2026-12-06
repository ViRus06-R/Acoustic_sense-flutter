import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import 'misc_widgets.dart';

Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  bool destructive = false,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title, style: AppText.title),
      content: Text(message, style: AppText.body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(backgroundColor: AppColors.danger)
              : null,
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Destructive confirmation that requires typing a word (e.g. PURGE).
Future<bool> typeToConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String word,
  String confirmLabel = 'Delete',
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => _TypeToConfirm(
      title: title,
      message: message,
      word: word,
      confirmLabel: confirmLabel,
    ),
  );
  return ok ?? false;
}

class _TypeToConfirm extends StatefulWidget {
  const _TypeToConfirm({
    required this.title,
    required this.message,
    required this.word,
    required this.confirmLabel,
  });
  final String title;
  final String message;
  final String word;
  final String confirmLabel;

  @override
  State<_TypeToConfirm> createState() => _TypeToConfirmState();
}

class _TypeToConfirmState extends State<_TypeToConfirm> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final match = _c.text == widget.word;
    return AlertDialog(
      title: Text(widget.title, style: AppText.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.message, style: AppText.body),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _c,
            autocorrect: false,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: 'Type ${widget.word} to confirm',
            ),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
          onPressed: match ? () => Navigator.pop(context, true) : null,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}

/// Shows MQTT credentials ONCE with copy buttons and a warning.
Future<void> showCredentialsDialog(
  BuildContext context,
  NodeCredentials creds,
) {
  Widget row(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppText.caption),
              SelectableText(
                value,
                style: AppText.numeric.copyWith(fontFamily: 'monospace'),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Copy $label',
          icon: const Icon(Icons.copy_rounded),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: value));
            ScaffoldMessenger.maybeOf(context)
                ?.showSnackBar(SnackBar(content: Text('$label copied')));
          },
        ),
      ],
    ),
  );

  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text('Credentials for ${creds.nodeId}', style: AppText.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ErrorBox(
              'These MQTT credentials are shown only once. Copy them into the node\'s provisioning tool now. If they are lost, rotate the credentials.',
              tone: Tone.warning,
            ),
            const SizedBox(height: AppSpacing.lg),
            if (creds.brokerHost.isNotEmpty) row('Broker', creds.brokerHost),
            row('Username', creds.username),
            row('Password', creds.password),
          ],
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('I have saved them'),
        ),
      ],
    ),
  );
}
