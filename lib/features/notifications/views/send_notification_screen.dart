import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../auth/data/models/app_user.dart';
import '../data/models/app_notification.dart';
import 'managers/send_notification_view_model.dart';

/// Admin Send Notification screen matching `design/screens/10-send-notification`.
class SendNotificationScreen extends ConsumerStatefulWidget {
  const SendNotificationScreen({super.key});

  @override
  ConsumerState<SendNotificationScreen> createState() =>
      _SendNotificationScreenState();
}

class _SendNotificationScreenState
    extends ConsumerState<SendNotificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();

  NotificationAudience _audience = NotificationAudience.all;
  AppUser? _selectedUser;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  String _audienceLabel(AppLocalizations l10n) {
    return switch (_audience) {
      NotificationAudience.all => l10n.audienceAll,
      NotificationAudience.trainers => l10n.audienceTrainers,
      NotificationAudience.trainees => l10n.audienceTrainees,
      NotificationAudience.vip => l10n.audienceVip,
      NotificationAudience.regular => l10n.audienceRegular,
      NotificationAudience.user =>
        _selectedUser?.name ?? l10n.audienceOnePerson,
    };
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final ok = await ref.read(sendNotificationViewModelProvider.notifier).send(
          title: _titleCtrl.text,
          body: _bodyCtrl.text,
          audience: _audience,
          targetUser:
              _audience == NotificationAudience.user ? _selectedUser : null,
        );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.notificationSentMsg)),
      );
      _titleCtrl.clear();
      _bodyCtrl.clear();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);
    final usersAsync = ref.watch(activeNotificationRecipientsProvider);
    final sendState = ref.watch(sendNotificationViewModelProvider);

    final audiences = <(NotificationAudience, String)>[
      (NotificationAudience.all, l10n.audienceAll),
      (NotificationAudience.trainers, l10n.audienceTrainers),
      (NotificationAudience.trainees, l10n.audienceTrainees),
      (NotificationAudience.vip, l10n.audienceVip),
      (NotificationAudience.regular, l10n.audienceRegular),
      (NotificationAudience.user, l10n.audienceOnePerson),
    ];

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.pop(),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Text(l10n.sendNotificationTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 4),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              ElSafyCard(
                borderColor: semantic.accentHighlight.withValues(alpha: 0.45),
                child: Row(
                  children: [
                    Icon(Symbols.info,
                        color: semantic.accentHighlight, size: 20),
                    const SizedBox(width: AppTheme.gutterSm),
                    Expanded(
                      child: Text(
                        l10n.noPushServerNotice,
                        style: textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Text(l10n.audienceLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              Wrap(
                spacing: AppTheme.gutterSm,
                runSpacing: AppTheme.gutterXs,
                children: [
                  for (final entry in audiences)
                    ChoiceChip(
                      label: Text(entry.$2),
                      selected: _audience == entry.$1,
                      showCheckmark: false,
                      shape: const StadiumBorder(),
                      onSelected: (_) {
                        setState(() {
                          _audience = entry.$1;
                          if (_audience != NotificationAudience.user) {
                            _selectedUser = null;
                          }
                        });
                      },
                    ),
                ],
              ),
              if (_audience == NotificationAudience.user) ...[
                const SizedBox(height: AppTheme.gutterMd),
                Text(l10n.selectRecipientLabel, style: textTheme.labelMedium),
                const SizedBox(height: AppTheme.gutterXs),
                usersAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => Text(l10n.errorGeneric),
                  data: (users) => DropdownButtonFormField<AppUser>(
                    isExpanded: true,
                    initialValue: _selectedUser,
                    items: users
                        .map(
                          (u) => DropdownMenuItem(
                            value: u,
                            child: Text(
                              '${u.name} (${u.role.value})',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (u) => setState(() => _selectedUser = u),
                    validator: (v) =>
                        v == null ? l10n.errorRequiredField : null,
                  ),
                ),
              ],
              const SizedBox(height: AppTheme.gutterLg),
              Text(l10n.notificationTitleLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _titleCtrl,
                onChanged: (_) => setState(() {}),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.notificationBodyLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _bodyCtrl,
                maxLines: 3,
                onChanged: (_) => setState(() {}),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.livePreviewLabel,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text(
                    l10n.toPrefix(_audienceLabel(l10n)),
                    style: textTheme.labelSmall?.copyWith(
                      color: semantic.accentHighlight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterXs),
              ElSafyCard(
                borderColor: semantic.accentHighlight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: semantic.accentHighlight,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        Expanded(
                          child: Text(
                            _titleCtrl.text.trim().isEmpty
                                ? l10n.notificationTitleLabel
                                : _titleCtrl.text.trim(),
                            style: textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(l10n.todayLabel, style: textTheme.bodySmall),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterXs),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 17),
                      child: Text(
                        _bodyCtrl.text.trim().isEmpty
                            ? l10n.notificationBodyLabel
                            : _bodyCtrl.text.trim(),
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (sendState is SendNotificationError) ...[
                const SizedBox(height: AppTheme.gutterSm),
                Text(
                  sendState.error.message,
                  style: textTheme.bodySmall?.copyWith(color: scheme.error),
                ),
              ],
              const SizedBox(height: AppTheme.gutterLg),
              ElSafyButton(
                label: l10n.sendNotificationTitle,
                icon: Symbols.send,
                isLoading: sendState is SendNotificationSubmitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
