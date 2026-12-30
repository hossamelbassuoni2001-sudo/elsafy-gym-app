import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense.freezed.dart';
part 'expense.g.dart';

enum ExpenseCategory {
  electricity('electricity'),
  water('water'),
  maintenance('maintenance'),
  salaries('salaries'),
  rent('rent'),
  other('other');

  const ExpenseCategory(this.value);
  final String value;

  static ExpenseCategory fromString(String? value) {
    return ExpenseCategory.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ExpenseCategory.other,
    );
  }
}

@freezed
abstract class Expense with _$Expense {
  const Expense._();

  const factory Expense({
    required String id,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    @Default('') String note,
    double? kwhReading,
    double? m3Reading,
    String? linkedMaintenanceId,
    required String createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Expense;

  factory Expense.fromJson(Map<String, dynamic> json) =>
      _$ExpenseFromJson(json);
}
