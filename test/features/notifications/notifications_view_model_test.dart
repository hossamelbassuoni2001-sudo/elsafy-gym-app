import 'dart:async';

import 'package:elsafy_gym_app/core/router/app_router.dart';
import 'package:elsafy_gym_app/core/router/route_names.dart';
import 'package:elsafy_gym_app/core/services/local_notification_service.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/data/repositories/auth_repository.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/notifications/data/models/app_notification.dart';
import 'package:elsafy_gym_app/features/notifications/data/repositories/notification_repository.dart';
import 'package:elsafy_gym_app/features/notifications/views/managers/notifications_view_model.dart';
import 'package:elsafy_gym_app/features/notifications/views/managers/send_notification_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakePhase6NotificationService implements LocalNotificationService {
  final List<String> shownTitles = [];
  final List<String> scheduledExpiryUsers = [];
  final List<String> cancelledExpiryUsers = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> scheduleCheckoutReminder({
    required String attendanceId,
    required DateTime triggerAt,
    required String title,
    required String body,
  }) async {}

  @override
  Future<void> cancelCheckoutReminder(String attendanceId) async {}

  @override
  Future<void> showInAppNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    shownTitles.add(title);
  }

  @override
  Future<void> scheduleExpiryReminders({
    required String userId,
    required DateTime subscriptionEndDate,
    required String title7d,
    required String body7d,
    required String title1d,
    required String body1d,
  }) async {
    scheduledExpiryUsers.add(userId);
  }

  @override
  Future<void> cancelExpiryReminders(String userId) async {
    cancelledExpiryUsers.add(userId);
  }
}

class FakeNotificationRepository implements NotificationRepository {
  final _controller = StreamController<List<AppNotification>>.broadcast();
  final List<AppNotification> sent = [];
  final List<String> markedReadIds = [];

  void emit(List<AppNotification> list) => _controller.add(list);

  @override
  Stream<List<AppNotification>> watchMyNotifications(AppUser user) =>
      _controller.stream;

  @override
  Stream<List<AppNotification>> watchAllNotifications() => _controller.stream;

  @override
  Stream<List<AppUser>> watchAllActiveUsers() => Stream.value(const []);

  @override
  Future<void> sendNotification({
    required String title,
    required String body,
    required NotificationAudience audience,
    AppUser? targetUser,
    required String createdBy,
    required String createdByName,
  }) async {
    sent.add(
      AppNotification(
        id: 'notif-${sent.length + 1}',
        title: title,
        body: body,
        audienceType: audience,
        audienceKeys: AppNotification.buildAudienceKeys(
          audience: audience,
          targetUserId: targetUser?.uid,
        ),
        targetUserId: targetUser?.uid,
        targetUserName: targetUser?.name,
        createdBy: createdBy,
        createdByName: createdByName,
      ),
    );
  }

  @override
  Future<void> markAsRead({
    required String notificationId,
    required String uid,
  }) async {
    markedReadIds.add(notificationId);
  }

  @override
  Future<void> markAllAsRead({
    required List<String> notificationIds,
    required String uid,
  }) async {
    markedReadIds.addAll(notificationIds);
  }
}

class FakeAuthRepo implements AuthRepository {
  bool signedOut = false;

  @override
  Stream<AppUser?> watchAuthUser() => Stream.value(null);

  @override
  Future<AppUser> signInWithIdentifier({
    required String identifier,
    required String password,
  }) async =>
      throw UnimplementedError();

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> signOut() async {
    signedOut = true;
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {}

  @override
  Future<int> getMaxSessionMinutes() async => 180;

  @override
  Future<void> updateMaxSessionMinutes(int minutes) async {}
}

void main() {
  const traineeVip = AppUser(
    uid: 't-vip',
    name: 'Omar',
    email: 'omar@elsafy.com',
    phone: '010',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
    active: true,
  );

  const trainer = AppUser(
    uid: 'tr-1',
    name: 'Tariq',
    email: 'tariq@elsafy.com',
    phone: '011',
    role: UserRole.trainer,
    active: true,
  );

  test('AppNotification audienceKeysForUser scopes VIP, Regular, Trainer, and User', () {
    expect(
      AppNotification.audienceKeysForUser(traineeVip),
      containsAll(['all', 'user_t-vip', 'trainees', 'vip']),
    );
    expect(
      AppNotification.audienceKeysForUser(traineeVip),
      isNot(contains('regular')),
    );
    expect(
      AppNotification.audienceKeysForUser(trainer),
      containsAll(['all', 'user_tr-1', 'trainers']),
    );
    expect(
      AppNotification.audienceKeysForUser(trainer),
      isNot(contains('trainees')),
    );
  });

  test('myNotificationsProvider fires in-app local notification for live unread messages', () async {
    final fakeRepo = FakeNotificationRepository();
    final fakeNotifService = FakePhase6NotificationService();
    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(traineeVip)),
        notificationRepositoryProvider.overrideWithValue(fakeRepo),
        localNotificationServiceProvider.overrideWithValue(fakeNotifService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(authStateProvider.future);
    final sub = container.listen(myNotificationsProvider, (_, _) {});
    addTearDown(sub.close);

    // Initial snapshot should not pop a local notification.
    fakeRepo.emit([
      const AppNotification(
        id: 'n1',
        title: 'Old Msg',
        body: 'Initial',
        audienceType: NotificationAudience.all,
        createdBy: 'admin-1',
      ),
    ]);
    await Future<void>.delayed(Duration.zero);
    expect(fakeNotifService.shownTitles, isEmpty);

    // New live unread notification triggers local notification.
    fakeRepo.emit([
      const AppNotification(
        id: 'n2',
        title: 'Live Alert',
        body: 'Gym closes early today',
        audienceType: NotificationAudience.vip,
        createdBy: 'admin-1',
      ),
      const AppNotification(
        id: 'n1',
        title: 'Old Msg',
        body: 'Initial',
        audienceType: NotificationAudience.all,
        createdBy: 'admin-1',
      ),
    ]);
    await Future<void>.delayed(Duration.zero);
    expect(fakeNotifService.shownTitles, ['Live Alert']);
  });

  test('expiryReminderSyncProvider schedules on trainee login/renewal and signOut cancels', () async {
    final fakeNotifService = FakePhase6NotificationService();
    final fakeAuthRepo = FakeAuthRepo();
    final traineeWithEnd = traineeVip.copyWith(
      subscriptionEndDate: DateTime.now().add(const Duration(days: 20)),
    );

    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(traineeWithEnd)),
        authRepositoryProvider.overrideWithValue(fakeAuthRepo),
        localNotificationServiceProvider.overrideWithValue(fakeNotifService),
      ],
    );
    addTearDown(container.dispose);

    await container.read(authStateProvider.future);
    container.read(expiryReminderSyncProvider);
    expect(fakeNotifService.scheduledExpiryUsers, ['t-vip']);

    await container.read(authViewModelProvider.notifier).signOut();
    expect(fakeNotifService.cancelledExpiryUsers, ['t-vip']);
    expect(fakeAuthRepo.signedOut, isTrue);
  });

  test('SendNotificationViewModel sends targeted message and NotificationsViewModel marks read', () async {
    final fakeRepo = FakeNotificationRepository();
    const admin = AppUser(
      uid: 'admin-1',
      name: 'Manager',
      email: 'admin@elsafy.com',
      phone: '012',
      role: UserRole.admin,
      active: true,
    );

    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(admin)),
        notificationRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final ok = await container
        .read(sendNotificationViewModelProvider.notifier)
        .send(
          title: 'VIP Notice',
          body: 'New equipment arrived',
          audience: NotificationAudience.vip,
        );
    expect(ok, isTrue);
    expect(fakeRepo.sent.single.audienceKeys, ['vip']);

    await container
        .read(notificationsViewModelProvider.notifier)
        .markAsRead('n1');
    expect(fakeRepo.markedReadIds, ['n1']);
  });

  test('Route guards allow /notifications for all roles and block non-admin from admin notification/discount routes', () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(traineeVip),
        location: RouteNames.notifications,
      ),
      isNull,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(trainer),
        location: RouteNames.adminDiscounts,
      ),
      RouteNames.trainerCheckIn,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(traineeVip),
        location: RouteNames.adminSendNotification,
      ),
      RouteNames.traineeHome,
    );
  });
}
