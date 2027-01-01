// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentItem _$EquipmentItemFromJson(Map<String, dynamic> json) =>
    _EquipmentItem(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String? ?? '',
      status:
          $enumDecodeNullable(_$EquipmentStatusEnumMap, json['status']) ??
          EquipmentStatus.working,
      nextServiceDate: json['nextServiceDate'] == null
          ? null
          : DateTime.parse(json['nextServiceDate'] as String),
      notes: json['notes'] as String? ?? '',
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$EquipmentItemToJson(_EquipmentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand': instance.brand,
      'status': _$EquipmentStatusEnumMap[instance.status]!,
      'nextServiceDate': instance.nextServiceDate?.toIso8601String(),
      'notes': instance.notes,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$EquipmentStatusEnumMap = {
  EquipmentStatus.working: 'working',
  EquipmentStatus.needsService: 'needs_service',
  EquipmentStatus.outOfOrder: 'out_of_order',
};
