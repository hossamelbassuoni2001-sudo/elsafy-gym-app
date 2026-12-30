// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_change_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LevelChangeLog _$LevelChangeLogFromJson(Map<String, dynamic> json) =>
    _LevelChangeLog(
      id: json['id'] as String,
      traineeId: json['traineeId'] as String,
      subscriptionId: json['subscriptionId'] as String,
      fromLevel: $enumDecode(_$TraineeLevelEnumMap, json['fromLevel']),
      toLevel: $enumDecode(_$TraineeLevelEnumMap, json['toLevel']),
      priceDifference: (json['priceDifference'] as num).toDouble(),
      changedBy: json['changedBy'] as String,
      changedByName: json['changedByName'] as String,
      changedAt: json['changedAt'] == null
          ? null
          : DateTime.parse(json['changedAt'] as String),
    );

Map<String, dynamic> _$LevelChangeLogToJson(_LevelChangeLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'traineeId': instance.traineeId,
      'subscriptionId': instance.subscriptionId,
      'fromLevel': _$TraineeLevelEnumMap[instance.fromLevel]!,
      'toLevel': _$TraineeLevelEnumMap[instance.toLevel]!,
      'priceDifference': instance.priceDifference,
      'changedBy': instance.changedBy,
      'changedByName': instance.changedByName,
      'changedAt': instance.changedAt?.toIso8601String(),
    };

const _$TraineeLevelEnumMap = {
  TraineeLevel.regular: 'regular',
  TraineeLevel.vip: 'vip',
};
