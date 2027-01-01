import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/attendance_record.dart';
import '../../data/repositories/attendance_repository.dart';
import 'my_session_view_model.dart';

final activeAttendanceProvider =
    StreamProvider.autoDispose<List<AttendanceRecord>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(attendanceRepositoryProvider).watchActive();
});

sealed class EndSessionActionState {
  const EndSessionActionState();
}

final class EndSessionIdle extends EndSessionActionState {
  const EndSessionIdle();
}

final class EndSessionSubmitting extends EndSessionActionState {
  const EndSessionSubmitting();
}

final class EndSessionSuccess extends EndSessionActionState {
  const EndSessionSuccess(this.record);
  final AttendanceRecord record;
}

final class EndSessionError extends EndSessionActionState {
  const EndSessionError(this.error);
  final AppException error;
}

/// Manages Trainer's live present-trainees list, "End Session", and periodic auto-close.
class PresentTraineesViewModel extends Notifier<EndSessionActionState> {
  Timer? _autoCloseTimer;

  @override
  EndSessionActionState build() {
    _autoCloseTimer?.cancel();
    _autoCloseTimer = Timer.periodic(
      const Duration(minutes: 5),
      (_) => runAutoCloseSweep(),
    );
    ref.onDispose(() => _autoCloseTimer?.cancel());
    Future.microtask(runAutoCloseSweep);
    return const EndSessionIdle();
  }

  Future<void> runAutoCloseSweep() async {
    final user = ref.read(authStateProvider).valueOrNull;
    if (user == null) return;
    final maxMinutes = ref.read(maxSessionMinutesProvider).valueOrNull ?? 180;
    try {
      await ref.read(attendanceRepositoryProvider).autoCloseExpiredSessions(
            maxSessionMinutes: maxMinutes,
            actorUid: user.uid,
          );
    } catch (_) {
      // Background sweep failure should not disrupt UI.
    }
  }

  Future<void> endSession(String attendanceId) async {
    if (state is EndSessionSubmitting) return;
    final trainer = ref.read(authStateProvider).valueOrNull;
    if (trainer == null) {
      state = const EndSessionError(PermissionFailure());
      return;
    }

    state = const EndSessionSubmitting();
    try {
      final completed = await ref.read(attendanceRepositoryProvider).endSession(
            attendanceId: attendanceId,
            trainerUid: trainer.uid,
          );
      state = EndSessionSuccess(completed);
    } on AppException catch (e) {
      state = EndSessionError(e);
    } catch (e) {
      state = EndSessionError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const EndSessionIdle();
}

final presentTraineesViewModelProvider =
    NotifierProvider<PresentTraineesViewModel, EndSessionActionState>(
  PresentTraineesViewModel.new,
);

class PresentTraineesQueryNotifier extends AutoDisposeNotifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value.trim().toLowerCase();
}

final presentTraineesQueryProvider =
    NotifierProvider.autoDispose<PresentTraineesQueryNotifier, String>(
  PresentTraineesQueryNotifier.new,
);

class FilteredPresentTrainees {
  const FilteredPresentTrainees({
    required this.records,
    required this.longCount,
    required this.maxSessionMinutes,
  });

  final List<AttendanceRecord> records;
  final int longCount;
  final int maxSessionMinutes;
}

final filteredPresentTraineesProvider =
    Provider.autoDispose<AsyncValue<FilteredPresentTrainees>>((ref) {
  final activeAsync = ref.watch(activeAttendanceProvider);
  final query = ref.watch(presentTraineesQueryProvider);
  final maxMinutes = ref.watch(maxSessionMinutesProvider).valueOrNull ?? 180;

  return activeAsync.whenData((records) {
    final filtered = records.where((r) {
      if (query.isEmpty) return true;
      return r.traineeName.toLowerCase().contains(query) ||
          (r.checkInCode?.contains(query) ?? false);
    }).toList();

    final longCount = filtered
        .where((r) => r.isMissedCheckout(maxSessionMinutes: maxMinutes))
        .length;

    return FilteredPresentTrainees(
      records: filtered,
      longCount: longCount,
      maxSessionMinutes: maxMinutes,
    );
  });
});
