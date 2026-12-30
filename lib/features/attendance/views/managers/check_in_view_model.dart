import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/attendance_record.dart';
import '../../data/repositories/attendance_repository.dart';

sealed class CheckInActionState {
  const CheckInActionState();
}

final class CheckInIdle extends CheckInActionState {
  const CheckInIdle();
}

final class CheckInSubmitting extends CheckInActionState {
  const CheckInSubmitting();
}

final class CheckInSuccess extends CheckInActionState {
  const CheckInSuccess(this.record);
  final AttendanceRecord record;
}

final class CheckInError extends CheckInActionState {
  const CheckInError(this.error);
  final AppException error;
}

class CheckInViewModel extends Notifier<CheckInActionState> {
  @override
  CheckInActionState build() => const CheckInIdle();

  Future<void> submitCheckIn({
    required String qrOrCode,
    required CheckInMethod method,
  }) async {
    if (state is CheckInSubmitting) return;
    final trainer = ref.read(authStateProvider).valueOrNull;
    if (trainer == null) {
      state = const CheckInError(PermissionFailure());
      return;
    }

    state = const CheckInSubmitting();
    try {
      final record = await ref.read(attendanceRepositoryProvider).checkIn(
            qrOrCode: qrOrCode,
            method: method,
            trainerUid: trainer.uid,
          );
      state = CheckInSuccess(record);
    } on AppException catch (e) {
      state = CheckInError(e);
    } catch (e) {
      state = CheckInError(UnknownFailure(e.toString()));
    }
  }

  void reset() => state = const CheckInIdle();
}

final checkInViewModelProvider =
    NotifierProvider<CheckInViewModel, CheckInActionState>(
  CheckInViewModel.new,
);
