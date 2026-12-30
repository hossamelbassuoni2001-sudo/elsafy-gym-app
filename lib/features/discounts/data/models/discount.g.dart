// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Discount _$DiscountFromJson(Map<String, dynamic> json) => _Discount(
  id: json['id'] as String,
  name: json['name'] as String,
  type: $enumDecode(_$DiscountTypeEnumMap, json['type']),
  value: (json['value'] as num).toDouble(),
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  appliesTo: $enumDecode(_$DiscountTargetEnumMap, json['appliesTo']),
  active: json['active'] as bool? ?? true,
  createdBy: json['createdBy'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$DiscountToJson(_Discount instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': _$DiscountTypeEnumMap[instance.type]!,
  'value': instance.value,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'appliesTo': _$DiscountTargetEnumMap[instance.appliesTo]!,
  'active': instance.active,
  'createdBy': instance.createdBy,
  'createdAt': instance.createdAt?.toIso8601String(),
};

const _$DiscountTypeEnumMap = {
  DiscountType.percentage: 'percentage',
  DiscountType.fixed: 'fixed',
};

const _$DiscountTargetEnumMap = {
  DiscountTarget.regular: 'regular',
  DiscountTarget.vip: 'vip',
  DiscountTarget.both: 'both',
};
