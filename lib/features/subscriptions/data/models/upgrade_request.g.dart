// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upgrade_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpgradeRequest _$UpgradeRequestFromJson(Map<String, dynamic> json) =>
    _UpgradeRequest(
      id: json['id'] as String,
      requestCode: json['requestCode'] as String,
      traineeId: json['traineeId'] as String,
      traineeName: json['traineeName'] as String,
      type: $enumDecode(_$UpgradeTypeEnumMap, json['type']),
      durationMonths: (json['durationMonths'] as num?)?.toInt() ?? 1,
      estimatedAmount: (json['estimatedAmount'] as num).toDouble(),
      confirmedAmount: (json['confirmedAmount'] as num?)?.toDouble(),
      status: $enumDecode(_$UpgradeRequestStatusEnumMap, json['status']),
      requestedAt: json['requestedAt'] == null
          ? null
          : DateTime.parse(json['requestedAt'] as String),
      reviewedBy: json['reviewedBy'] as String?,
      reviewedAt: json['reviewedAt'] == null
          ? null
          : DateTime.parse(json['reviewedAt'] as String),
    );

Map<String, dynamic> _$UpgradeRequestToJson(_UpgradeRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'requestCode': instance.requestCode,
      'traineeId': instance.traineeId,
      'traineeName': instance.traineeName,
      'type': _$UpgradeTypeEnumMap[instance.type]!,
      'durationMonths': instance.durationMonths,
      'estimatedAmount': instance.estimatedAmount,
      'confirmedAmount': instance.confirmedAmount,
      'status': _$UpgradeRequestStatusEnumMap[instance.status]!,
      'requestedAt': instance.requestedAt?.toIso8601String(),
      'reviewedBy': instance.reviewedBy,
      'reviewedAt': instance.reviewedAt?.toIso8601String(),
    };

const _$UpgradeTypeEnumMap = {
  UpgradeType.remainingDays: 'remaining_days',
  UpgradeType.renewAsVip: 'renew_as_vip',
};

const _$UpgradeRequestStatusEnumMap = {
  UpgradeRequestStatus.pending: 'pending',
  UpgradeRequestStatus.approved: 'approved',
  UpgradeRequestStatus.rejected: 'rejected',
  UpgradeRequestStatus.cancelled: 'cancelled',
};
