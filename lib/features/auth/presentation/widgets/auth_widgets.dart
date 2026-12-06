import 'package:material_ui/material_ui.dart';

import '../../../../core/models/admin_models.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/misc_widgets.dart';

/// Scrollable, centred layout for auth screens.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.children,
    this.showBack = false,
    this.title,
  });

  final List<Widget> children;
  final bool showBack;
  final String? title;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: showBack
        ? AppBar(
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.text,
            title: title == null ? null : Text(title!, style: AppText.title),
          )
        : null,
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    ),
  );
}

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const AppLogo(size: 52),
      const SizedBox(height: AppSpacing.lg),
      Semantics(header: true, child: Text(title, style: AppText.headline)),
      if (subtitle != null) ...[
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle!, style: AppText.muted),
      ],
      const SizedBox(height: AppSpacing.xl),
    ],
  );
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    this.label = 'Password',
    this.validator,
    this.onChanged,
    this.errorText,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
    this.autofillHints = const [AutofillHints.password],
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String> autofillHints;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    obscureText: _obscure,
    autocorrect: false,
    enableSuggestions: false,
    autofillHints: widget.autofillHints,
    textInputAction: widget.textInputAction,
    onChanged: widget.onChanged,
    onFieldSubmitted: widget.onSubmitted,
    validator: widget.validator,
    decoration: InputDecoration(
      labelText: widget.label,
      errorText: widget.errorText,
      suffixIcon: IconButton(
        tooltip: _obscure ? 'Show password' : 'Hide password',
        icon: Icon(
          _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      ),
    ),
  );
}

/// Strength meter plus the policy checklist.
class PasswordPolicyFeedback extends StatelessWidget {
  const PasswordPolicyFeedback({
    super.key,
    required this.password,
    required this.policy,
  });
  final String password;
  final PasswordPolicy policy;

  @override
  Widget build(BuildContext context) {
    final strength = passwordStrength(password);
    final color = switch (strength) {
      PasswordStrength.empty => AppColors.border,
      PasswordStrength.weak => AppColors.danger,
      PasswordStrength.fair => AppColors.warning,
      PasswordStrength.good => AppColors.teal,
      PasswordStrength.strong => AppColors.success,
    };
    final checks = PasswordCheck.evaluate(password, policy);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        Semantics(
          label: strength == PasswordStrength.empty
              ? 'Password strength'
              : 'Password strength ${strength.label}',
          excludeSemantics: true,
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: strength.fraction,
                    minHeight: 6,
                    color: color,
                    backgroundColor: AppColors.border,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              SizedBox(
                width: 56,
                child: Text(
                  strength.label,
                  style: AppText.caption.copyWith(color: AppColors.text),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final c in checks)
          Semantics(
            label: '${c.label}: ${c.met ? 'met' : 'not met'}',
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Icon(
                    c.met ? Icons.check_circle : Icons.radio_button_unchecked,
                    size: 16,
                    color: c.met ? AppColors.success : AppColors.offline,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      c.label,
                      style: AppText.caption.copyWith(
                        color: c.met ? AppColors.successDark : AppColors.muted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
