// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceRecord _$AttendanceRecordFromJson(Map<String, dynamic> json) =>
    _AttendanceRecord(
      id: json['id'] as String,
      dateKey: json['dateKey'] as String,
      traineeId: json['traineeId'] as String,
      traineeName: json['traineeName'] as String,
      level: $enumDecode(_$TraineeLevelEnumMap, json['level']),
      status: $enumDecode(_$AttendanceStatusEnumMap, json['status']),
      checkInAt: DateTime.parse(json['checkInAt'] as String),
      checkInBy: json['checkInBy'] as String,
      checkInMethod: $enumDecode(_$CheckInMethodEnumMap, json['checkInMethod']),
      checkInCode: json['checkInCode'] as String?,
      checkOutAt: json['checkOutAt'] == null
          ? null
          : DateTime.parse(json['checkOutAt'] as String),
      checkOutMethod: $enumDecodeNullable(
        _$CheckOutMethodEnumMap,
        json['checkOutMethod'],
      ),
      checkOutBy: json['checkOutBy'] as String?,
      exitToken: json['exitToken'] as String?,
    );

Map<String, dynamic> _$AttendanceRecordToJson(_AttendanceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dateKey': instance.dateKey,
      'traineeId': instance.traineeId,
      'traineeName': instance.traineeName,
      'level': _$TraineeLevelEnumMap[instance.level]!,
      'status': _$AttendanceStatusEnumMap[instance.status]!,
      'checkInAt': instance.checkInAt.toIso8601String(),
      'checkInBy': instance.checkInBy,
      'checkInMethod': _$CheckInMethodEnumMap[instance.checkInMethod]!,
      'checkInCode': instance.checkInCode,
      'checkOutAt': instance.checkOutAt?.toIso8601String(),
      'checkOutMethod': _$CheckOutMethodEnumMap[instance.checkOutMethod],
      'checkOutBy': instance.checkOutBy,
      'exitToken': instance.exitToken,
    };

const _$TraineeLevelEnumMap = {
  TraineeLevel.regular: 'regular',
  TraineeLevel.vip: 'vip',
};

const _$AttendanceStatusEnumMap = {
  AttendanceStatus.active: 'active',
  AttendanceStatus.completed: 'completed',
};

const _$CheckInMethodEnumMap = {
  CheckInMethod.trainerQr: 'trainer_qr',
  CheckInMethod.trainerCode: 'trainer_code',
};

const _$CheckOutMethodEnumMap = {
  CheckOutMethod.exitQr: 'exit_qr',
  CheckOutMethod.trainer: 'trainer',
  CheckOutMethod.autoClosed: 'auto_closed',
};
