import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_item.freezed.dart';
part 'equipment_item.g.dart';

enum EquipmentStatus {
  working('working'),
  needsService('needs_service'),
  outOfOrder('out_of_order');

  const EquipmentStatus(this.value);
  final String value;

  static EquipmentStatus fromString(String? value) {
    return EquipmentStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => EquipmentStatus.working,
    );
  }
}

@freezed
abstract class EquipmentItem with _$EquipmentItem {
  const EquipmentItem._();

  const factory EquipmentItem({
    required String id,
    required String name,
    @Default('') String brand,
    @Default(EquipmentStatus.working) EquipmentStatus status,
    DateTime? nextServiceDate,
    @Default('') String notes,
    DateTime? updatedAt,
  }) = _EquipmentItem;

  factory EquipmentItem.fromJson(Map<String, dynamic> json) =>
      _$EquipmentItemFromJson(json);
}
