import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/admin_models.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_messenger.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../application/auth_forms.dart';
import 'widgets/auth_widgets.dart';

/// Reset password (deep link /reset-password?token=...) and, with
/// [welcome] = true, set password for administrator-created users
/// (/set-password?token=...).
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.token,
    this.welcome = false,
  });
  final String token;
  final bool welcome;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _busy = false;
  String? _error;
  bool _expired = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final repo = ref.read(authRepositoryProvider);
      if (widget.welcome) {
        await repo.setPassword(widget.token, _password.text);
      } else {
        await repo.resetPassword(widget.token, _password.text);
      }
      if (!mounted) return;
      showAppMessage(
        widget.welcome
            ? 'Password set. You can now sign in.'
            : 'Password changed. Sign in with your new password.',
        tone: Tone.success,
      );
      context.go('/sign-in');
    } catch (e) {
      final err = ApiException.from(e);
      setState(() {
        if (err.code == 'link_expired' || err.statusCode == 410) {
          _expired = true;
        } else {
          _error = err.fieldErrors['password'] ?? err.message;
        }
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final policy =
        ref.watch(passwordPolicyProvider).value ?? const PasswordPolicy();
    if (_expired || widget.token.isEmpty) {
      return AuthScaffold(
        children: [
          const AuthHeader(title: 'This link has expired'),
          const Text(
            'For your security, password links work once and for a limited time. Request a new one.',
            style: AppText.body,
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: () => context.go('/forgot-password'),
            child: const Text('Request a new link'),
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton(
            onPressed: () => context.go('/sign-in'),
            child: const Text('Back to sign in'),
          ),
        ],
      );
    }
    return AuthScaffold(
      children: [
        AuthHeader(
          title: widget.welcome
              ? 'Welcome to Acoustic Sense'
              : 'Choose a new password',
          subtitle: widget.welcome
              ? 'An administrator created your account. Set a password to finish signing up.'
              : 'Your new password must meet every rule below.',
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PasswordField(
                controller: _password,
                label: 'New password',
                autofillHints: const [AutofillHints.newPassword],
                onChanged: (_) => setState(() {}),
                validator: (v) => Validators.password(v, policy),
              ),
              PasswordPolicyFeedback(password: _password.text, policy: policy),
              const SizedBox(height: AppSpacing.lg),
              PasswordField(
                controller: _confirm,
                label: 'Confirm new password',
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                validator: (v) => Validators.confirm(v, _password.text),
              ),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.md),
          ErrorBox(_error!),
        ],
        const SizedBox(height: AppSpacing.xl),
        FilledButton(
          onPressed: _busy ? null : _submit,
          child: Text(widget.welcome ? 'Set password' : 'Change password'),
        ),
      ],
    );
  }
}
