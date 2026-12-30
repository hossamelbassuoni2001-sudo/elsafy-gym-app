import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/data/models/user_role.dart';

part 'attendance_record.freezed.dart';
part 'attendance_record.g.dart';

@JsonEnum(valueField: 'value')
enum AttendanceStatus {
  active('active'),
  completed('completed');

  const AttendanceStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum CheckInMethod {
  trainerQr('trainer_qr'),
  trainerCode('trainer_code');

  const CheckInMethod(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum CheckOutMethod {
  exitQr('exit_qr'),
  trainer('trainer'),
  autoClosed('auto_closed');

  const CheckOutMethod(this.value);
  final String value;
}

/// Firestore model for `attendance/{traineeId_yyyy-MM-dd}`.
@freezed
abstract class AttendanceRecord with _$AttendanceRecord {
  const AttendanceRecord._();

  const factory AttendanceRecord({
    required String id,
    required String dateKey,
    required String traineeId,
    required String traineeName,
    required TraineeLevel level,
    required AttendanceStatus status,
    required DateTime checkInAt,
    required String checkInBy,
    required CheckInMethod checkInMethod,
    String? checkInCode,
    DateTime? checkOutAt,
    CheckOutMethod? checkOutMethod,
    String? checkOutBy,
    String? exitToken,
  }) = _AttendanceRecord;

  bool isMissedCheckout({
    required int maxSessionMinutes,
    DateTime? now,
  }) {
    if (status != AttendanceStatus.active) return false;
    final ref = now ?? DateTime.now();
    return ref.difference(checkInAt).inMinutes >= maxSessionMinutes;
  }

  Duration? get duration {
    if (checkOutAt == null) return null;
    return checkOutAt!.difference(checkInAt);
  }

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRecordFromJson(json);
}
