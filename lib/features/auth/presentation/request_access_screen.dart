import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/admin_models.dart';
import '../../../core/models/auth_models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../application/auth_forms.dart';
import 'widgets/auth_widgets.dart';

class RequestAccessScreen extends ConsumerStatefulWidget {
  const RequestAccessScreen({super.key});

  @override
  ConsumerState<RequestAccessScreen> createState() =>
      _RequestAccessScreenState();
}

class _RequestAccessScreenState extends ConsumerState<RequestAccessScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _reason = TextEditingController();
  final _sites = <String>{};
  bool _ack = false;
  bool _ackError = false;
  bool _busy = false;
  String? _error;
  Map<String, String> _fieldErrors = {};

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm, _reason]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit(PasswordPolicy policy) async {
    setState(() {
      _error = null;
      _fieldErrors = {};
      _ackError = !_ack;
    });
    final valid = _form.currentState?.validate() ?? false;
    if (!valid || !_ack) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .register(
            RegistrationRequest(
              name: _name.text.trim(),
              email: _email.text.trim(),
              password: _password.text,
              requestedSiteIds: _sites.toList(),
              reason: _reason.text.trim().isEmpty ? null : _reason.text.trim(),
              acknowledged: _ack,
            ),
          );
      if (!mounted) return;
      context.go(
        '/check-email?email=${Uri.encodeComponent(_email.text.trim())}',
      );
    } catch (e) {
      final err = ApiException.from(e);
      setState(() {
        _fieldErrors = err.fieldErrors;
        _error = err.message;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final policy =
        ref.watch(passwordPolicyProvider).value ?? const PasswordPolicy();
    final sites = ref.watch(publicSitesProvider).value ?? const [];
    return AuthScaffold(
      showBack: true,
      children: [
        const AuthHeader(
          title: 'Request access',
          subtitle: 'An administrator reviews every request and assigns your role and sites.',
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                decoration: InputDecoration(
                  labelText: 'Full name',
                  errorText: _fieldErrors['name'],
                ),
                validator: Validators.name,
              ),
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(
                  labelText: 'Work email',
                  errorText: _fieldErrors['email'],
                ),
                validator: Validators.email,
              ),
              const SizedBox(height: AppSpacing.lg),
              PasswordField(
                controller: _password,
                autofillHints: const [AutofillHints.newPassword],
                errorText: _fieldErrors['password'],
                onChanged: (_) => setState(() {}),
                validator: (v) => Validators.password(v, policy),
              ),
              PasswordPolicyFeedback(password: _password.text, policy: policy),
              const SizedBox(height: AppSpacing.lg),
              PasswordField(
                controller: _confirm,
                label: 'Confirm password',
                autofillHints: const [AutofillHints.newPassword],
                validator: (v) => Validators.confirm(v, _password.text),
              ),
              if (sites.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                const Text(
                  'Sites you need (optional)',
                  style: AppText.subtitle,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final s in sites)
                      FilterChip(
                        label: Text(s.name),
                        selected: _sites.contains(s.id),
                        onSelected: (v) => setState(
                          () => v ? _sites.add(s.id) : _sites.remove(s.id),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              TextFormField(
                controller: _reason,
                maxLength: 300,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Why do you need access? (optional)',
                  alignLabelWithHint: true,
                ),
                validator: (v) => Validators.maxLength(v, 300),
              ),
              const SizedBox(height: AppSpacing.sm),
              MergeSemantics(
                child: CheckboxListTile(
                  value: _ack,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (v) => setState(() {
                    _ack = v ?? false;
                    if (_ack) _ackError = false;
                  }),
                  title: const Text(
                    'I understand this system monitors industrial equipment and access is logged',
                    style: AppText.body,
                  ),
                  subtitle: _ackError || _fieldErrors['acknowledged'] != null
                      ? Text(
                          _fieldErrors['acknowledged'] ??
                              'Please confirm before continuing.',
                          style: AppText.caption.copyWith(
                            color: AppColors.dangerDark,
                          ),
                        )
                      : null,
                ),
              ),
              if (_error != null && _fieldErrors.isEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                ErrorBox(_error!),
              ],
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: _busy ? null : () => _submit(policy),
                child: _busy
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: AppColors.white,
                        ),
                      )
                    : const Text('Request access'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
