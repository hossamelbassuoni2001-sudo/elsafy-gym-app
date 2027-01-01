import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../auth/views/managers/auth_view_model.dart';
import '../data/models/app_notification.dart';
import 'managers/notifications_view_model.dart';

enum _NotificationFilter { all, unread }

/// Notifications inbox matching `design/screens/03-notifications`.
class NotificationsListScreen extends ConsumerStatefulWidget {
  const NotificationsListScreen({super.key});

  @override
  ConsumerState<NotificationsListScreen> createState() =>
      _NotificationsListScreenState();
}

class _NotificationsListScreenState
    extends ConsumerState<NotificationsListScreen> {
  _NotificationFilter _filter = _NotificationFilter.all;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
    final listAsync = ref.watch(myNotificationsProvider);

    final scheme = Theme.of(context).colorScheme;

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
        title: Text(l10n.notificationsTitle, style: textTheme.headlineSmall),
        actions: [
          listAsync.whenOrNull(
                data: (items) {
                  final hasUnread = items.any((n) => !n.isReadBy(uid));
                  if (!hasUnread) return const SizedBox.shrink();
                  return TextButton(
                    onPressed: () => ref
                        .read(notificationsViewModelProvider.notifier)
                        .markAllAsRead(items),
                    child: Text(l10n.markAllRead),
                  );
                },
              ) ??
              const SizedBox.shrink(),
        ],
      ),
      body: listAsync.when(
        loading: () => const LoadingView(),
        error: (err, _) => ErrorView(
          message: l10n.errorGeneric,
          onRetry: () => ref.invalidate(myNotificationsProvider),
          retryLabel: l10n.retry,
        ),
        data: (items) {
          final unreadCount = items.where((n) => !n.isReadBy(uid)).length;
          final filtered = _filter == _NotificationFilter.unread
              ? items.where((n) => !n.isReadBy(uid)).toList()
              : items;

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                Wrap(
                  spacing: AppTheme.gutterSm,
                  runSpacing: AppTheme.gutterXs,
                  children: [
                    ChoiceChip(
                      label: Text(l10n.allFilterCount(items.length)),
                      selected: _filter == _NotificationFilter.all,
                      onSelected: (_) =>
                          setState(() => _filter = _NotificationFilter.all),
                      showCheckmark: false,
                      shape: const StadiumBorder(),
                    ),
                    ChoiceChip(
                      label: Text(l10n.unreadFilterCount(unreadCount)),
                      selected: _filter == _NotificationFilter.unread,
                      onSelected: (_) =>
                          setState(() => _filter = _NotificationFilter.unread),
                      showCheckmark: false,
                      shape: const StadiumBorder(),
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.gutterLg),
                if (filtered.isEmpty)
                  EmptyView(
                    title: _filter == _NotificationFilter.unread
                        ? l10n.noUnreadNotifications
                        : l10n.noNotificationsYet,
                    icon: Symbols.notifications_off,
                  )
                else
                  for (final item in filtered) ...[
                    _NotificationCard(
                      notification: item,
                      isUnread: !item.isReadBy(uid),
                      locale: locale,
                      onTap: () {
                        if (!item.isReadBy(uid)) {
                          ref
                              .read(notificationsViewModelProvider.notifier)
                              .markAsRead(item.id);
                        }
                      },
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.isUnread,
    required this.locale,
    required this.onTap,
  });

  final AppNotification notification;
  final bool isUnread;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dateText = notification.createdAt != null
        ? DateFormat.MMMd(locale).add_jm().format(notification.createdAt!)
        : '';

    return ElSafyCard(
      onTap: onTap,
      backgroundColor: isUnread
          ? Theme.of(context).colorScheme.surfaceContainerHigh
          : null,
      borderColor: isUnread
          ? AppSemanticColors.of(context).accentHighlight
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (isUnread) ...[
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: AppSemanticColors.of(context).accentHighlight,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppTheme.gutterSm),
              ],
              Expanded(
                child: Text(
                  notification.title,
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (dateText.isNotEmpty) ...[
                const SizedBox(width: AppTheme.gutterSm),
                Text(dateText, style: textTheme.bodySmall),
              ],
            ],
          ),
          const SizedBox(height: AppTheme.gutterXs),
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: isUnread ? 17 : 0,
            ),
            child: Text(
              notification.body,
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
