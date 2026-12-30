// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Expense _$ExpenseFromJson(Map<String, dynamic> json) => _Expense(
  id: json['id'] as String,
  category: $enumDecode(_$ExpenseCategoryEnumMap, json['category']),
  amount: (json['amount'] as num).toDouble(),
  date: DateTime.parse(json['date'] as String),
  note: json['note'] as String? ?? '',
  kwhReading: (json['kwhReading'] as num?)?.toDouble(),
  m3Reading: (json['m3Reading'] as num?)?.toDouble(),
  linkedMaintenanceId: json['linkedMaintenanceId'] as String?,
  createdBy: json['createdBy'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ExpenseToJson(_Expense instance) => <String, dynamic>{
  'id': instance.id,
  'category': _$ExpenseCategoryEnumMap[instance.category]!,
  'amount': instance.amount,
  'date': instance.date.toIso8601String(),
  'note': instance.note,
  'kwhReading': instance.kwhReading,
  'm3Reading': instance.m3Reading,
  'linkedMaintenanceId': instance.linkedMaintenanceId,
  'createdBy': instance.createdBy,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

const _$ExpenseCategoryEnumMap = {
  ExpenseCategory.electricity: 'electricity',
  ExpenseCategory.water: 'water',
  ExpenseCategory.maintenance: 'maintenance',
  ExpenseCategory.salaries: 'salaries',
  ExpenseCategory.rent: 'rent',
  ExpenseCategory.other: 'other',
};
