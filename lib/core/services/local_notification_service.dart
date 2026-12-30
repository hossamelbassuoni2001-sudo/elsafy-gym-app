import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/cairo_time.dart';

/// Wraps `flutter_local_notifications` for on-device reminders without a server.
abstract class LocalNotificationService {
  Future<void> initialize();

  Future<void> scheduleCheckoutReminder({
    required String attendanceId,
    required DateTime triggerAt,
    required String title,
    required String body,
  });

  Future<void> cancelCheckoutReminder(String attendanceId);

  Future<void> showInAppNotification({
    required int id,
    required String title,
    required String body,
  });

  Future<void> scheduleExpiryReminders({
    required String userId,
    required DateTime subscriptionEndDate,
    required String title7d,
    required String body7d,
    required String title1d,
    required String body1d,
  });

  Future<void> cancelExpiryReminders(String userId);
}

class FlutterLocalNotificationService implements LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static int _idForCheckout(String attendanceId) =>
      attendanceId.hashCode & 0x7fffffff;

  static int _idForExpiry7d(String userId) =>
      'expiry_7d_$userId'.hashCode & 0x7fffffff;

  static int _idForExpiry1d(String userId) =>
      'expiry_1d_$userId'.hashCode & 0x7fffffff;

  @override
  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    CairoTime.ensureInitialized();
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      const InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      ),
    );
    _initialized = true;
  }

  @override
  Future<void> scheduleCheckoutReminder({
    required String attendanceId,
    required DateTime triggerAt,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    await initialize();
    final now = CairoTime.now();
    final target = CairoTime.fromDateTime(triggerAt);
    if (!target.isAfter(now)) return;

    try {
      await _plugin.zonedSchedule(
        _idForCheckout(attendanceId),
        title,
        body,
        target,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'elsafy_checkout_reminders',
            'Check-out Reminders',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      debugPrint('Failed to schedule checkout reminder: $e');
    }
  }

  @override
  Future<void> cancelCheckoutReminder(String attendanceId) async {
    if (kIsWeb) return;
    try {
      await _plugin.cancel(_idForCheckout(attendanceId));
    } catch (e) {
      debugPrint('Failed to cancel checkout reminder: $e');
    }
  }

  @override
  Future<void> showInAppNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    await initialize();
    try {
      await _plugin.show(
        id & 0x7fffffff,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'elsafy_live_updates',
            'El-Safy Updates',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    } catch (e) {
      debugPrint('Failed to show notification: $e');
    }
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
    if (kIsWeb) return;
    await initialize();
    final now = CairoTime.now();

    Future<void> scheduleOne(
      int id,
      DateTime at,
      String title,
      String body,
    ) async {
      final target = CairoTime.fromDateTime(at);
      if (!target.isAfter(now)) {
        await _plugin.cancel(id);
        return;
      }
      try {
        await _plugin.zonedSchedule(
          id,
          title,
          body,
          target,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'elsafy_expiry_reminders',
              'Subscription Expiry Reminders',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
      } catch (e) {
        debugPrint('Failed to schedule expiry reminder: $e');
      }
    }

    await scheduleOne(
      _idForExpiry7d(userId),
      subscriptionEndDate.subtract(const Duration(days: 7)),
      title7d,
      body7d,
    );
    await scheduleOne(
      _idForExpiry1d(userId),
      subscriptionEndDate.subtract(const Duration(days: 1)),
      title1d,
      body1d,
    );
  }

  @override
  Future<void> cancelExpiryReminders(String userId) async {
    if (kIsWeb) return;
    try {
      await _plugin.cancel(_idForExpiry7d(userId));
      await _plugin.cancel(_idForExpiry1d(userId));
    } catch (e) {
      debugPrint('Failed to cancel expiry reminders: $e');
    }
  }
}

final localNotificationServiceProvider =
    Provider<LocalNotificationService>((ref) {
  return FlutterLocalNotificationService();
});
