// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Subscription _$SubscriptionFromJson(Map<String, dynamic> json) =>
    _Subscription(
      id: json['id'] as String,
      traineeId: json['traineeId'] as String,
      traineeName: json['traineeName'] as String,
      level: $enumDecode(_$TraineeLevelEnumMap, json['level']),
      durationMonths: (json['durationMonths'] as num).toInt(),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      basePrice: (json['basePrice'] as num).toDouble(),
      discountId: json['discountId'] as String?,
      discountTitle: json['discountTitle'] as String?,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0,
      finalAmount: (json['finalAmount'] as num).toDouble(),
      recordedBy: json['recordedBy'] as String,
      recordedByName: json['recordedByName'] as String,
      isRenewal: json['isRenewal'] as bool? ?? false,
      paidAt: json['paidAt'] == null
          ? null
          : DateTime.parse(json['paidAt'] as String),
    );

Map<String, dynamic> _$SubscriptionToJson(_Subscription instance) =>
    <String, dynamic>{
      'id': instance.id,
      'traineeId': instance.traineeId,
      'traineeName': instance.traineeName,
      'level': _$TraineeLevelEnumMap[instance.level]!,
      'durationMonths': instance.durationMonths,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'basePrice': instance.basePrice,
      'discountId': instance.discountId,
      'discountTitle': instance.discountTitle,
      'discountAmount': instance.discountAmount,
      'finalAmount': instance.finalAmount,
      'recordedBy': instance.recordedBy,
      'recordedByName': instance.recordedByName,
      'isRenewal': instance.isRenewal,
      'paidAt': instance.paidAt?.toIso8601String(),
    };

const _$TraineeLevelEnumMap = {
  TraineeLevel.regular: 'regular',
  TraineeLevel.vip: 'vip',
};
