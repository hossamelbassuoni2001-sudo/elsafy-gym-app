import 'dart:async';

import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/dashboard/views/managers/dashboard_view_model.dart';
import 'package:elsafy_gym_app/features/expenses/data/models/expense.dart';
import 'package:elsafy_gym_app/features/expenses/data/repositories/expense_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeExpenseRepository implements ExpenseRepository {
  final _controllers = <String, StreamController<List<Expense>>>{};
  final _recordsByMonth = <String, List<Expense>>{};

  String _key(int year, int month) => '$year-$month';

  void setExpenses(int year, int month, List<Expense> items) {
    final k = _key(year, month);
    _recordsByMonth[k] = List<Expense>.from(items);
    _controllers[k]?.add(List<Expense>.from(items));
  }

  @override
  Stream<List<Expense>> watchExpensesForMonth({
    required int year,
    required int month,
  }) {
    final k = _key(year, month);
    final ctrl = _controllers.putIfAbsent(
      k,
      () => StreamController<List<Expense>>.broadcast(),
    );
    Future.microtask(
      () => ctrl.add(_recordsByMonth[k] ?? const []),
    );
    return ctrl.stream;
  }

  @override
  Future<void> addExpense({
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
    required String createdBy,
  }) async {
    final k = _key(date.year, date.month);
    final list = List<Expense>.from(_recordsByMonth[k] ?? const []);
    list.add(
      Expense(
        id: 'exp-${list.length + 1}',
        category: category,
        amount: amount,
        date: date,
        note: note,
        kwhReading: kwhReading,
        m3Reading: m3Reading,
        createdBy: createdBy,
      ),
    );
    setExpenses(date.year, date.month, list);
  }

  @override
  Future<void> updateExpense({
    required Expense existing,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  }) async {
    final k = _key(date.year, date.month);
    final list = List<Expense>.from(_recordsByMonth[k] ?? const []);
    final idx = list.indexWhere((e) => e.id == existing.id);
    if (idx != -1) {
      list[idx] = Expense(
        id: existing.id,
        category: category,
        amount: amount,
        date: date,
        note: note,
        kwhReading: kwhReading,
        m3Reading: m3Reading,
        createdBy: existing.createdBy,
      );
      setExpenses(date.year, date.month, list);
    }
  }
}

void main() {
  const adminUser = AppUser(
    uid: 'admin-1',
    name: 'Admin',
    email: 'admin@elsafy.com',
    phone: '01000000000',
    role: UserRole.admin,
    active: true,
  );

  group('UtilityUsageSummary', () {
    test('returns empty when no electricity or water expenses exist', () {
      final summary = UtilityUsageSummary.compute(
        currentMonth: [
          Expense(
            id: '1',
            category: ExpenseCategory.rent,
            amount: 5000,
            date: DateTime(2027, 1, 5),
            note: 'Rent',
            createdBy: 'admin-1',
          ),
        ],
        previousMonth: const [],
      );

      expect(summary.isEmpty, isTrue);
      expect(summary.hasElectricity, isFalse);
      expect(summary.hasWater, isFalse);
      expect(summary.electricityKwh, 0);
      expect(summary.waterM3, 0);
    });

    test('sums electricity kWh/cost, water m3/cost, and previous-period deltas',
        () {
      final summary = UtilityUsageSummary.compute(
        currentMonth: [
          Expense(
            id: 'e1',
            category: ExpenseCategory.electricity,
            amount: 1200,
            date: DateTime(2027, 1, 5),
            note: 'Main meter',
            kwhReading: 1500,
            createdBy: 'admin-1',
          ),
          Expense(
            id: 'e2',
            category: ExpenseCategory.electricity,
            amount: 800,
            date: DateTime(2027, 1, 12),
            note: 'AC',
            kwhReading: 1000,
            createdBy: 'admin-1',
          ),
          Expense(
            id: 'w1',
            category: ExpenseCategory.water,
            amount: 500,
            date: DateTime(2027, 1, 10),
            note: 'Water bill',
            m3Reading: 90,
            createdBy: 'admin-1',
          ),
        ],
        previousMonth: [
          Expense(
            id: 'pe1',
            category: ExpenseCategory.electricity,
            amount: 1600,
            date: DateTime(2026, 12, 5),
            note: 'Prev elec',
            kwhReading: 2000,
            createdBy: 'admin-1',
          ),
          Expense(
            id: 'pw1',
            category: ExpenseCategory.water,
            amount: 600,
            date: DateTime(2026, 12, 10),
            note: 'Prev water',
            m3Reading: 100,
            createdBy: 'admin-1',
          ),
        ],
      );

      expect(summary.isEmpty, isFalse);
      expect(summary.electricityKwh, 2500);
      expect(summary.electricityCost, 2000);
      expect(summary.waterM3, 90);
      expect(summary.waterCost, 500);
      expect(summary.electricityChangePercent, closeTo(25.0, 0.01));
      expect(summary.waterChangePercent, closeTo(-10.0, 0.01));
      expect(summary.electricityShare, closeTo(0.8, 0.001));
      expect(summary.waterShare, closeTo(0.2, 0.001));
    });
  });

  group('utilityUsageProvider', () {
    test('updates automatically when electricity and water expenses are added',
        () async {
      final fakeRepo = _FakeExpenseRepository();
      final container = ProviderContainer(
        overrides: [
          expenseRepositoryProvider.overrideWithValue(fakeRepo),
          authStateProvider.overrideWith((ref) => Stream.value(adminUser)),
        ],
      );
      addTearDown(container.dispose);

      container.read(dashboardMonthProvider.notifier).setMonth(2027, 1);

      final sub = container.listen(utilityUsageProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(container.read(utilityUsageProvider).valueOrNull?.isEmpty, isTrue);

      await fakeRepo.addExpense(
        category: ExpenseCategory.electricity,
        amount: 1500,
        date: DateTime(2027, 1, 15),
        note: 'Jan electricity',
        kwhReading: 1850,
        createdBy: adminUser.uid,
      );
      await fakeRepo.addExpense(
        category: ExpenseCategory.water,
        amount: 450,
        date: DateTime(2027, 1, 16),
        note: 'Jan water',
        m3Reading: 72.5,
        createdBy: adminUser.uid,
      );

      await Future<void>.delayed(const Duration(milliseconds: 20));
      final updated = container.read(utilityUsageProvider).valueOrNull!;
      expect(updated.isEmpty, isFalse);
      expect(updated.electricityKwh, 1850);
      expect(updated.electricityCost, 1500);
      expect(updated.waterM3, 72.5);
      expect(updated.waterCost, 450);
    });
  });
}
