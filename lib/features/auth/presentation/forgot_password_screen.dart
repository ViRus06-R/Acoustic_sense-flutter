import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/misc_widgets.dart';
import 'widgets/auth_widgets.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  bool _sent = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).forgotPassword(_email.text);
      setState(() => _sent = true);
    } catch (e) {
      final err = ApiException.from(e);
      // Never reveal whether the account exists.
      if (err.isNetwork || err.kind == ApiErrorKind.server) {
        setState(() => _error = err.message);
      } else {
        setState(() => _sent = true);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    showBack: true,
    children: _sent
        ? [
            const AuthHeader(title: 'Check your email'),
            const ErrorBox(
              'If an account exists for that email, a reset link has been sent.',
              tone: Tone.success,
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: () => context.go('/sign-in'),
              child: const Text('Back to sign in'),
            ),
          ]
        : [
            const AuthHeader(
              title: 'Forgot password',
              subtitle: 'Enter your work email and we will send a reset link.',
            ),
            Form(
              key: _form,
              child: TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: const InputDecoration(labelText: 'Work email'),
                validator: Validators.email,
                onFieldSubmitted: (_) => _submit(),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.md),
              ErrorBox(_error!),
            ],
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: _busy ? null : _submit,
              child: const Text('Send reset link'),
            ),
          ],
  );
}
