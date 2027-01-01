import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/local_notification_service.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/attendance_record.dart';
import '../../data/repositories/attendance_repository.dart';

final maxSessionMinutesProvider = StreamProvider.autoDispose<int>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(180);
  return ref.watch(attendanceRepositoryProvider).watchMaxSessionMinutes();
});

/// Streams the signed-in trainee's today session and manages local checkout reminders.
final mySessionProvider = StreamProvider<AttendanceRecord?>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(null);

  final repo = ref.watch(attendanceRepositoryProvider);
  final notifications = ref.watch(localNotificationServiceProvider);
  final maxMinutes = ref.read(maxSessionMinutesProvider).valueOrNull ?? 180;

  return repo.watchMySession(user.uid).map((record) {
    if (record != null && record.status == AttendanceStatus.active) {
      notifications.scheduleCheckoutReminder(
        attendanceId: record.id,
        triggerAt: record.checkInAt.add(Duration(minutes: maxMinutes)),
        title: 'El-Safy',
        body: 'Did you forget to check out?',
      );
    } else if (record != null && record.status == AttendanceStatus.completed) {
      notifications.cancelCheckoutReminder(record.id);
    }
    return record;
  });
});

class MySessionViewModel extends Notifier<AsyncValue<AttendanceRecord?>> {
  @override
  AsyncValue<AttendanceRecord?> build() {
    return ref.watch(mySessionProvider);
  }
}

final mySessionViewModelProvider =
    NotifierProvider<MySessionViewModel, AsyncValue<AttendanceRecord?>>(
  MySessionViewModel.new,
);
