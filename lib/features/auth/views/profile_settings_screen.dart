import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/services/preferences_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/el_safy_button.dart';
import '../../../core/widgets/el_safy_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../data/models/user_role.dart';
import 'managers/auth_view_model.dart';
import 'managers/profile_settings_view_model.dart';
import 'widgets/language_pill_switch.dart';

/// Profile & Settings screen matching `design/screens/04-profile-settings/ProfileAndSettings.html`.
class ProfileSettingsScreen extends ConsumerWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final user = ref.watch(authStateProvider).valueOrNull;
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final isAr = locale.languageCode == 'ar';

    final initials = _initialsFor(user?.name ?? l10n.appTitle);
    final badgeLabel = switch (user?.role) {
      UserRole.admin => l10n.roleAdmin,
      UserRole.trainer => l10n.roleTrainer,
      UserRole.trainee =>
        user?.level == TraineeLevel.vip ? l10n.levelVip : l10n.levelRegular,
      null => '',
    };

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: scheme.surfaceContainerHigh,
                            foregroundColor: scheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Text(
                            l10n.profileAndSettings,
                            style: textTheme.headlineMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterXl),
                    ElSafyCard(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: AppColors.accent,
                            child: Text(
                              initials,
                              style: textTheme.headlineSmall?.copyWith(
                                color: AppColors.onAccent,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppTheme.gutterLg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        user?.name ?? '',
                                        style: textTheme.titleLarge,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (badgeLabel.isNotEmpty) ...[
                                      const SizedBox(width: AppTheme.gutterSm),
                                      StatusBadge(label: badgeLabel),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: AppTheme.gutterXs),
                                Text(
                                  (user?.phone.isNotEmpty ?? false)
                                      ? user!.phone
                                      : (user?.email ?? ''),
                                  style: AppTypography.monoMedium(
                                    scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterXl),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.gutterXs,
                      ),
                      child: Text(
                        l10n.preferences,
                        style: textTheme.labelMedium,
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                    ElSafyCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(AppTheme.gutterLg),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.translate_rounded,
                                  color: scheme.primary,
                                ),
                                const SizedBox(width: AppTheme.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.language,
                                        style: textTheme.titleMedium,
                                      ),
                                      Text(
                                        isAr
                                            ? l10n.languageSubAr
                                            : l10n.languageSubEn,
                                        style: textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                const LanguagePillSwitch(),
                              ],
                            ),
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.all(AppTheme.gutterLg),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.contrast_rounded,
                                  color: scheme.primary,
                                ),
                                const SizedBox(width: AppTheme.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        l10n.theme,
                                        style: textTheme.titleMedium,
                                      ),
                                      Text(
                                        isDark ? l10n.darkMode : l10n.lightMode,
                                        style: textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                _ThemePillSwitch(isDark: isDark),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterXl),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.gutterXs,
                      ),
                      child: Text(l10n.account, style: textTheme.labelMedium),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                    ElSafyCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(
                              Icons.key_rounded,
                              color: scheme.onSurfaceVariant,
                            ),
                            title: Text(
                              l10n.changePassword,
                              style: textTheme.titleMedium,
                            ),
                            trailing: Icon(
                              Icons.chevron_right_rounded,
                              color: scheme.onSurfaceVariant,
                            ),
                            onTap: () =>
                                _showChangePasswordDialog(context, ref),
                          ),
                          if (user?.role == UserRole.admin) ...[
                            const Divider(),
                            ListTile(
                              leading: Icon(
                                Icons.timer_outlined,
                                color: scheme.onSurfaceVariant,
                              ),
                              title: Text(
                                l10n.gymSettings,
                                style: textTheme.titleMedium,
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: scheme.onSurfaceVariant,
                              ),
                              onTap: () => _showMaxSessionDialog(context, ref),
                            ),
                          ],
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.all(AppTheme.gutterLg),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: scheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: AppTheme.gutterMd),
                                Expanded(
                                  child: Text(
                                    l10n.appVersion,
                                    style: textTheme.titleMedium,
                                  ),
                                ),
                                Text(
                                  '2.4.0',
                                  style: AppTypography.monoMedium(
                                    scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyButton(
                label: l10n.logOut,
                icon: Icons.logout_rounded,
                isDestructive: true,
                onPressed: () =>
                    ref.read(authViewModelProvider.notifier).signOut(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _initialsFor(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'ES';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    return '${parts.first.characters.first}${parts.last.characters.first}'
        .toUpperCase();
  }

  Future<void> _showChangePasswordDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context);
    final currentCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.changePassword),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: currentCtrl,
                obscureText: true,
                decoration: InputDecoration(hintText: l10n.currentPassword),
                validator: (v) =>
                    (v == null || v.isEmpty) ? l10n.errorRequiredField : null,
              ),
              const SizedBox(height: AppTheme.gutterSm),
              TextFormField(
                controller: newCtrl,
                obscureText: true,
                decoration: InputDecoration(hintText: l10n.newPassword),
                validator: (v) =>
                    (v == null || v.length < 6) ? l10n.passwordTooShort : null,
              ),
              const SizedBox(height: AppTheme.gutterSm),
              TextFormField(
                controller: confirmCtrl,
                obscureText: true,
                decoration: InputDecoration(hintText: l10n.confirmPassword),
                validator: (v) =>
                    v != newCtrl.text ? l10n.passwordMismatch : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.of(ctx).pop(true);
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref
          .read(profileSettingsViewModelProvider.notifier)
          .changePassword(
            currentPassword: currentCtrl.text,
            newPassword: newCtrl.text,
          );
      if (context.mounted) {
        final state = ref.read(profileSettingsViewModelProvider);
        final msg = state is ProfileSettingsSuccess
            ? l10n.passwordUpdated
            : l10n.errorGeneric;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
      }
    }

    currentCtrl.dispose();
    newCtrl.dispose();
    confirmCtrl.dispose();
  }

  Future<void> _showMaxSessionDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context);
    final vm = ref.read(profileSettingsViewModelProvider.notifier);
    final initial = await vm.loadMaxSessionMinutes();
    if (!context.mounted) return;
    final ctrl = TextEditingController(text: initial.toString());

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.gymSettings),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: l10n.maxSessionMinutes),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (saved == true) {
      final parsed = int.tryParse(ctrl.text.trim());
      if (parsed != null && parsed > 0) {
        await vm.updateMaxSessionMinutes(parsed);
      }
    }
    ctrl.dispose();
  }
}

class _ThemePillSwitch extends ConsumerWidget {
  const _ThemePillSwitch({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppTheme.gutterXs),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ThemeOption(
            label: l10n.dark,
            selected: isDark,
            onTap: () => ref
                .read(themeModeProvider.notifier)
                .setThemeMode(ThemeMode.dark),
          ),
          _ThemeOption(
            label: l10n.light,
            selected: !isDark,
            onTap: () => ref
                .read(themeModeProvider.notifier)
                .setThemeMode(ThemeMode.light),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.gutterMd,
          vertical: AppTheme.gutterXs,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: selected ? AppColors.onAccent : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
