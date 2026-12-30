import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/local_notification_service.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/app_notification.dart';
import '../../data/repositories/notification_repository.dart';

/// Streams notifications addressed to the signed-in user and fires a local
/// notification when a new unread message arrives while the app is running.
final myNotificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);

  final seenIds = <String>{};
  var initialized = false;
  final notifier = ref.read(localNotificationServiceProvider);

  return ref
      .watch(notificationRepositoryProvider)
      .watchMyNotifications(user)
      .map((list) {
    if (!initialized) {
      seenIds.addAll(list.map((n) => n.id));
      initialized = true;
    } else {
      for (final n in list) {
        if (!seenIds.contains(n.id)) {
          seenIds.add(n.id);
          if (!n.isReadBy(user.uid) && n.createdBy != user.uid) {
            notifier.showInAppNotification(
              id: n.id.hashCode,
              title: n.title,
              body: n.body,
            );
          }
        }
      }
    }
    return list;
  });
});

final unreadNotificationsCountProvider = Provider<int>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  final list = ref.watch(myNotificationsProvider).valueOrNull ?? const [];
  if (user == null) return 0;
  return list.where((n) => !n.isReadBy(user.uid)).length;
});

/// Schedules/reschedules 7-day and 1-day subscription expiry reminders on the
/// trainee's device whenever their subscription end date changes.
final expiryReminderSyncProvider = Provider<void>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null || user.role != UserRole.trainee) return;
  final endDate = user.subscriptionEndDate;
  if (endDate == null) return;

  ref.read(localNotificationServiceProvider).scheduleExpiryReminders(
        userId: user.uid,
        subscriptionEndDate: endDate,
        title7d: 'Subscription expiring in 7 days',
        body7d: 'Your El-Safy membership expires in 7 days. Renew soon!',
        title1d: 'Subscription expires tomorrow',
        body1d: 'Your El-Safy membership expires in 1 day. Renew at reception!',
      );
});

class NotificationsViewModel extends Notifier<void> {
  @override
  void build() {}

  Future<void> markAsRead(String notificationId) async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) return;
    await ref
        .read(notificationRepositoryProvider)
        .markAsRead(notificationId: notificationId, uid: user.uid);
  }

  Future<void> markAllAsRead(List<AppNotification> items) async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) return;
    final unreadIds = items
        .where((n) => !n.isReadBy(user.uid))
        .map((n) => n.id)
        .toList();
    if (unreadIds.isEmpty) return;
    await ref
        .read(notificationRepositoryProvider)
        .markAllAsRead(notificationIds: unreadIds, uid: user.uid);
  }
}

final notificationsViewModelProvider =
    NotifierProvider<NotificationsViewModel, void>(NotificationsViewModel.new);
