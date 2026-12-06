import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_messenger.dart';
import 'widgets/auth_widgets.dart';

class CheckEmailScreen extends ConsumerStatefulWidget {
  const CheckEmailScreen({super.key, required this.email});
  final String email;

  @override
  ConsumerState<CheckEmailScreen> createState() => _CheckEmailScreenState();
}

class _CheckEmailScreenState extends ConsumerState<CheckEmailScreen> {
  static const _cooldown = 60;
  int _left = _cooldown;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  void _startCooldown() {
    _left = _cooldown;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _left--);
      if (_left <= 0) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _resend() async {
    try {
      await ref.read(authRepositoryProvider).resendVerification(widget.email);
      showAppMessage('Verification email sent again.', tone: Tone.success);
      setState(_startCooldown);
    } catch (e) {
      showAppMessage(ApiException.from(e).message, tone: Tone.danger);
    }
  }

  @override
  Widget build(BuildContext context) => AuthScaffold(
    children: [
      const AuthHeader(title: 'Check your email'),
      const Icon(
        Icons.mark_email_unread_outlined,
        size: 56,
        color: AppColors.tealDark,
      ),
      const SizedBox(height: AppSpacing.lg),
      Text(
        'We sent a verification link to ${widget.email.isEmpty ? 'your email' : widget.email}. '
        'Open it on this phone to verify your address. An administrator will then review your request.',
        style: AppText.body,
      ),
      const SizedBox(height: AppSpacing.xl),
      OutlinedButton(
        onPressed: _left > 0 ? null : _resend,
        child: Text(_left > 0 ? 'Resend in ${_left}s' : 'Resend email'),
      ),
      const SizedBox(height: AppSpacing.md),
      FilledButton(
        onPressed: () => context.go('/sign-in'),
        child: const Text('Back to sign in'),
      ),
    ],
  );
}
