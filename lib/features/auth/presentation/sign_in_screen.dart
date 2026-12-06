import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/security/secure_screen.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/misc_widgets.dart';
import '../application/auth_controller.dart';
import '../application/auth_forms.dart';
import 'widgets/auth_widgets.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;
  bool _busy = false;
  String? _error;
  DateTime? _lockedUntil;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    final saved = ref
        .read(keyValueStoreProvider)
        .get(AuthController.rememberedEmailKey);
    if (saved != null) _email.text = saved;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Duration get _lockRemaining => _lockedUntil == null
      ? Duration.zero
      : _lockedUntil!.difference(DateTime.now());

  bool get _locked => _lockRemaining > Duration.zero;

  void _startLock(Duration d) {
    _lockedUntil = DateTime.now().add(d);
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (!_locked) {
        _ticker?.cancel();
        _lockedUntil = null;
      }
      setState(() {});
    });
  }

  Future<void> _submit() async {
    if (_busy || _locked) return;
    setState(() => _error = null);
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .signIn(_email.text, _password.text, rememberMe: _remember);
    } catch (e) {
      final f = signInFailureFrom(e);
      if (!mounted) return;
      switch (f) {
        case InvalidCredentials():
          setState(() => _error = f.message);
        case AccountLocked():
          _startLock(f.retryAfter);
          setState(() => _error = null);
        case PendingApproval():
          ref
              .read(authControllerProvider.notifier)
              .showPendingApproval(name: f.name, submittedAt: f.submittedAt);
        case AccountBlocked():
          setState(() => _error = f.message);
        case GenericFailure():
          setState(() => _error = f.message);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final notice = ref.watch(authControllerProvider.select((s) => s.notice));
    final mock = ref.watch(appConfigProvider).isMock;
    return SecureScreen(
      child: AuthScaffold(
        children: [
          const AuthHeader(
            title: 'Hear machine faults before they happen.',
            subtitle: 'Sign in to monitor your machines.',
          ),
          if (notice != null) ...[
            ErrorBox(notice, tone: Tone.info),
            const SizedBox(height: AppSpacing.lg),
          ],
          AutofillGroup(
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    key: const Key('signin.email'),
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: Validators.email,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PasswordField(
                    key: const Key('signin.password'),
                    controller: _password,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Password is required.'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      MergeSemantics(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Switch(
                              value: _remember,
                              onChanged: (v) => setState(() => _remember = v),
                            ),
                            const SizedBox(width: 6),
                            const Text('Remember me', style: AppText.body),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/forgot-password'),
                        child: const Text('Forgot password?'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (_locked) ...[
                    ErrorBox(
                      'Account locked, try again in ${Fmt.mmss(_lockRemaining)}',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ] else if (_error != null) ...[
                    ErrorBox(_error!),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  FilledButton(
                    key: const Key('signin.submit'),
                    onPressed: _busy || _locked ? null : _submit,
                    child: _busy
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: AppColors.white,
                            ),
                          )
                        : const Text('Sign in'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text('New here?', style: AppText.muted),
              TextButton(
                onPressed: () => context.push('/request-access'),
                child: const Text('Request access'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            'Access is role-based and approved by an administrator.',
            textAlign: TextAlign.center,
            style: AppText.caption,
          ),
          if (mock) ...[
            const SizedBox(height: AppSpacing.xl),
            const _DemoAccountsHint(),
          ],
        ],
      ),
    );
  }
}

class _DemoAccountsHint extends StatelessWidget {
  const _DemoAccountsHint();

  @override
  Widget build(BuildContext context) => const ErrorBox(
    'MOCK mode - demo data only. Demo sign-in: admin@acoustic.demo, '
    'faaiz@acoustic.demo (engineer), usman@acoustic.demo (viewer); '
    'password Demo@12345.',
    tone: Tone.info,
  );
}
