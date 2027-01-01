import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/attendance_record.dart';
import '../../data/repositories/attendance_repository.dart';
import 'my_session_view_model.dart';

final todayAttendanceProvider =
    StreamProvider.autoDispose<List<AttendanceRecord>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(attendanceRepositoryProvider).watchToday();
});

final exitTokenProvider = StreamProvider.autoDispose<String>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value('');
  return ref.watch(attendanceRepositoryProvider).watchExitToken();
});

final attendanceByDateProvider =
    StreamProvider.autoDispose.family<List<AttendanceRecord>, String>(
        (ref, dateKey) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(attendanceRepositoryProvider).watchAttendanceByDate(dateKey);
});

class LiveFloorSnapshot {
  const LiveFloorSnapshot({
    required this.activeInGym,
    required this.missedCheckouts,
    required this.departedToday,
    required this.totalCheckInsToday,
  });

  final List<AttendanceRecord> activeInGym;
  final List<AttendanceRecord> missedCheckouts;
  final List<AttendanceRecord> departedToday;
  final int totalCheckInsToday;

  int get liveOccupancy => activeInGym.length;
}

/// Computes live occupancy (excluding missed check-outs) and triggers auto-close.
class LiveFloorViewModel extends Notifier<AsyncValue<LiveFloorSnapshot>> {
  Timer? _autoCloseTimer;

  @override
  AsyncValue<LiveFloorSnapshot> build() {
    _autoCloseTimer?.cancel();
    _autoCloseTimer = Timer.periodic(
      const Duration(minutes: 5),
      (_) => _runAutoClose(),
    );
    ref.onDispose(() => _autoCloseTimer?.cancel());
    Future.microtask(_runAutoClose);

    final todayAsync = ref.watch(todayAttendanceProvider);
    final maxMinutes = ref.watch(maxSessionMinutesProvider).valueOrNull ?? 180;

    return todayAsync.whenData((records) {
      final now = DateTime.now();
      final activeInGym = <AttendanceRecord>[];
      final missed = <AttendanceRecord>[];
      final departed = <AttendanceRecord>[];

      for (final r in records) {
        if (r.status == AttendanceStatus.completed) {
          departed.add(r);
        } else if (r.isMissedCheckout(maxSessionMinutes: maxMinutes, now: now)) {
          missed.add(r);
        } else {
          activeInGym.add(r);
        }
      }

      return LiveFloorSnapshot(
        activeInGym: activeInGym,
        missedCheckouts: missed,
        departedToday: departed,
        totalCheckInsToday: records.length,
      );
    });
  }

  Future<void> _runAutoClose() async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) return;
    final maxMinutes = ref.read(maxSessionMinutesProvider).valueOrNull ?? 180;
    try {
      await ref.read(attendanceRepositoryProvider).autoCloseExpiredSessions(
            maxSessionMinutes: maxMinutes,
            actorUid: user.uid,
          );
    } catch (_) {}
  }

  /// Average session duration excluding `auto_closed` records.
  static Duration averageSessionDuration(List<AttendanceRecord> records) {
    final valid = records.where(
      (r) =>
          r.status == AttendanceStatus.completed &&
          r.checkOutMethod != CheckOutMethod.autoClosed &&
          r.duration != null,
    );
    if (valid.isEmpty) return Duration.zero;
    final totalMinutes =
        valid.fold<int>(0, (sum, r) => sum + r.duration!.inMinutes);
    return Duration(minutes: totalMinutes ~/ valid.length);
  }
}

final liveFloorViewModelProvider =
    NotifierProvider<LiveFloorViewModel, AsyncValue<LiveFloorSnapshot>>(
  LiveFloorViewModel.new,
);

sealed class ExitQrActionState {
  const ExitQrActionState();
}

final class ExitQrIdle extends ExitQrActionState {
  const ExitQrIdle();
}

final class ExitQrSubmitting extends ExitQrActionState {
  const ExitQrSubmitting();
}

final class ExitQrSuccess extends ExitQrActionState {
  const ExitQrSuccess();
}

final class ExitQrError extends ExitQrActionState {
  const ExitQrError(this.error);
  final AppException error;
}

class AdminExitQrViewModel extends Notifier<ExitQrActionState> {
  @override
  ExitQrActionState build() => const ExitQrIdle();

  Future<void> rotateToken() async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const ExitQrError(PermissionFailure());
      return;
    }
    state = const ExitQrSubmitting();
    try {
      await ref.read(attendanceRepositoryProvider).rotateExitToken(admin.uid);
      state = const ExitQrSuccess();
    } on AppException catch (e) {
      state = ExitQrError(e);
    } catch (e) {
      state = ExitQrError(UnknownFailure(e.toString()));
    }
  }

  Future<void> updateMaxSessionMinutes(int minutes) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) return;
    state = const ExitQrSubmitting();
    try {
      await ref
          .read(attendanceRepositoryProvider)
          .updateMaxSessionMinutes(minutes, admin.uid);
      state = const ExitQrSuccess();
    } on AppException catch (e) {
      state = ExitQrError(e);
    } catch (e) {
      state = ExitQrError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const ExitQrIdle();
}

final adminExitQrViewModelProvider =
    NotifierProvider<AdminExitQrViewModel, ExitQrActionState>(
  AdminExitQrViewModel.new,
);

final selectedReportDateProvider = StateProvider<String>((ref) {
  return CairoTime.dateKey();
});
