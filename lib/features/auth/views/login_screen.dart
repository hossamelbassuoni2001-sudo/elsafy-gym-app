import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/el_safy_button.dart';
import 'managers/auth_view_model.dart';
import 'widgets/language_pill_switch.dart';

/// Login screen matching `design/screens/02-login/Login.html`.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref
        .read(authViewModelProvider.notifier)
        .signIn(
          identifier: _identifierController.text,
          password: _passwordController.text,
        );
  }

  Future<void> _showForgotPasswordDialog() async {
    final l10n = AppLocalizations.of(context);
    final emailCtrl = TextEditingController(
      text: _identifierController.text.contains('@')
          ? _identifierController.text.trim()
          : '',
    );

    final sent = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.forgotPasswordDialogTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.forgotPasswordDialogBody),
            const SizedBox(height: AppTheme.gutterMd),
            TextField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(hintText: l10n.loginIdentifierHint),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final ok = await ref
                  .read(authViewModelProvider.notifier)
                  .sendPasswordReset(emailCtrl.text);
              if (ctx.mounted) Navigator.of(ctx).pop(ok);
            },
            child: Text(l10n.sendResetLink),
          ),
        ],
      ),
    );

    emailCtrl.dispose();
    if (sent == true && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.resetLinkSent)));
    }
  }

  String _localizeError(AppException error, AppLocalizations l10n) {
    return switch (error) {
      AccountDisabledFailure() => l10n.errorAccountDisabled,
      NetworkFailure() => l10n.errorNetwork,
      AuthFailure() => l10n.errorInvalidCredentials,
      _ => l10n.errorGeneric,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final actionState = ref.watch(authViewModelProvider);
    final isSubmitting = actionState is AuthActionSubmitting;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.pageMargin,
                vertical: AppTheme.gutterXl,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - AppTheme.gutterXl * 2,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusDefault,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.fitness_center_rounded,
                                  size: 20,
                                  color: AppColors.onAccent,
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterSm),
                              Flexible(
                                child: Text(
                                  l10n.appTitle,
                                  style: textTheme.headlineSmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        const LanguagePillSwitch(),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.gutterXl,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.loginTitle,
                              style: textTheme.headlineLarge,
                            ),
                            const SizedBox(height: AppTheme.gutterXs),
                            Text(
                              l10n.loginSubtitle,
                              style: textTheme.bodyMedium,
                            ),
                            const SizedBox(height: AppTheme.gutterXl),
                            Text(
                              l10n.loginIdentifierLabel,
                              style: textTheme.labelMedium,
                            ),
                            const SizedBox(height: AppTheme.gutterXs),
                            TextFormField(
                              controller: _identifierController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => ref
                                  .read(authViewModelProvider.notifier)
                                  .resetError(),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? l10n.errorRequiredField
                                  : null,
                              decoration: InputDecoration(
                                hintText: l10n.loginIdentifierHint,
                                prefixIcon: Icon(
                                  Icons.person_outline_rounded,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppTheme.gutterLg),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l10n.loginPasswordLabel,
                                  style: textTheme.labelMedium,
                                ),
                                GestureDetector(
                                  onTap: _showForgotPasswordDialog,
                                  child: Text(
                                    l10n.forgotPassword,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: scheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppTheme.gutterXs),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _submit(),
                              onChanged: (_) => ref
                                  .read(authViewModelProvider.notifier)
                                  .resetError(),
                              validator: (v) => (v == null || v.isEmpty)
                                  ? l10n.errorRequiredField
                                  : null,
                              decoration: InputDecoration(
                                hintText: l10n.loginPasswordHint,
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: scheme.onSurfaceVariant,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ),
                            if (actionState is AuthActionError) ...[
                              const SizedBox(height: AppTheme.gutterMd),
                              Container(
                                padding: const EdgeInsets.all(
                                  AppTheme.gutterMd,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.errorContainer,
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusDefault,
                                  ),
                                ),
                                child: Text(
                                  _localizeError(actionState.error, l10n),
                                  style: textTheme.bodySmall?.copyWith(
                                    color: scheme.onErrorContainer,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: AppTheme.gutterLg),
                            ElSafyButton(
                              label: l10n.signIn,
                              icon: Icons.arrow_forward_rounded,
                              isLoading: isSubmitting,
                              onPressed: _submit,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      l10n.loginFooterNote,
                      style: textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
