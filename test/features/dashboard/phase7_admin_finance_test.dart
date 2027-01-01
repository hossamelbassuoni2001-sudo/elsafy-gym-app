import 'package:elsafy_gym_app/core/router/app_router.dart';
import 'package:elsafy_gym_app/core/router/route_names.dart';
import 'package:elsafy_gym_app/core/utils/cairo_time.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/dashboard/data/models/dashboard_metrics.dart';
import 'package:elsafy_gym_app/features/expenses/data/models/expense.dart';
import 'package:elsafy_gym_app/features/expenses/data/repositories/expense_repository.dart';
import 'package:elsafy_gym_app/features/expenses/views/managers/expenses_view_model.dart';
import 'package:elsafy_gym_app/features/maintenance/data/models/equipment_item.dart';
import 'package:elsafy_gym_app/features/maintenance/data/models/maintenance_log.dart';
import 'package:elsafy_gym_app/features/maintenance/data/repositories/maintenance_repository.dart';
import 'package:elsafy_gym_app/features/maintenance/views/managers/maintenance_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeExpenseRepository implements ExpenseRepository {
  final List<Expense> items = [];

  @override
  Stream<List<Expense>> watchExpensesForMonth({
    required int year,
    required int month,
  }) =>
      Stream.value(items);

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
    items.add(
      Expense(
        id: 'exp-${items.length + 1}',
        category: category,
        amount: amount,
        date: date,
        note: note,
        kwhReading: kwhReading,
        m3Reading: m3Reading,
        createdBy: createdBy,
      ),
    );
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
    final idx = items.indexWhere((e) => e.id == existing.id);
    if (idx != -1) {
      items[idx] = existing.copyWith(
        category: category,
        amount: amount,
        date: date,
        note: note,
        kwhReading: kwhReading,
        m3Reading: m3Reading,
      );
    }
  }
}

class FakeMaintenanceRepository implements MaintenanceRepository {
  FakeMaintenanceRepository(this.expenseRepo);

  final FakeExpenseRepository expenseRepo;
  final List<EquipmentItem> equipment = [];
  final List<MaintenanceLog> logs = [];

  @override
  Stream<List<EquipmentItem>> watchEquipment() => Stream.value(equipment);

  @override
  Stream<List<MaintenanceLog>> watchLogsForEquipment(String equipmentId) =>
      Stream.value(logs.where((l) => l.equipmentId == equipmentId).toList());

  @override
  Future<void> addEquipment({
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    equipment.add(
      EquipmentItem(
        id: 'eq-${equipment.length + 1}',
        name: name,
        brand: brand,
        status: status,
        nextServiceDate: nextServiceDate,
      ),
    );
  }

  @override
  Future<void> updateEquipment({
    required EquipmentItem existing,
    required String name,
    required String brand,
    required EquipmentStatus status,
    DateTime? nextServiceDate,
    String notes = '',
  }) async {
    final idx = equipment.indexWhere((e) => e.id == existing.id);
    if (idx != -1) {
      equipment[idx] = existing.copyWith(
        name: name,
        brand: brand,
        status: status,
        nextServiceDate: nextServiceDate,
        notes: notes,
      );
    }
  }

  @override
  Future<void> logMaintenance({
    required EquipmentItem equipment,
    required String description,
    required double cost,
    required DateTime performedAt,
    DateTime? nextServiceDate,
    required EquipmentStatus newStatus,
    required String recordedBy,
  }) async {
    final logId = 'log-${logs.length + 1}';
    String? expId;
    if (cost > 0) {
      await expenseRepo.addExpense(
        category: ExpenseCategory.maintenance,
        amount: cost,
        date: performedAt,
        note: '${equipment.name}: $description',
        createdBy: recordedBy,
      );
      expId = expenseRepo.items.last.id;
    }
    logs.add(
      MaintenanceLog(
        id: logId,
        equipmentId: equipment.id,
        equipmentName: equipment.name,
        description: description,
        cost: cost,
        performedAt: performedAt,
        nextServiceDate: nextServiceDate,
        linkedExpenseId: expId,
        recordedBy: recordedBy,
      ),
    );
  }
}

void main() {
  const admin = AppUser(
    uid: 'admin-1',
    name: 'Manager',
    email: 'admin@elsafy.com',
    phone: '010',
    role: UserRole.admin,
    active: true,
  );

  test('DashboardCalculator computes net profit, utilities, and empty month', () {
    final empty = DashboardCalculator.compute(
      year: 2026,
      month: 11,
      subscriptionPayments: const [],
      levelChangePayments: const [],
      monthExpenses: const [],
      activeSubscriptions: 10,
      expiringSubscriptions: 2,
      traineesCount: 15,
      trainersCount: 3,
      liveOccupancy: 4,
      todayAttendance: 9,
    );
    expect(empty.netProfit, 0);
    expect(empty.isEmptyMonth, isTrue);

    final filled = DashboardCalculator.compute(
      year: 2026,
      month: 12,
      subscriptionPayments: const [5000, 3000],
      levelChangePayments: const [400],
      monthExpenses: [
        Expense(
          id: 'e1',
          category: ExpenseCategory.electricity,
          amount: 1200,
          date: DateTime(2026, 12, 20),
          kwhReading: 4820,
          createdBy: 'admin-1',
        ),
        Expense(
          id: 'e2',
          category: ExpenseCategory.water,
          amount: 300,
          date: DateTime(2026, 12, 21),
          m3Reading: 148,
          createdBy: 'admin-1',
        ),
        Expense(
          id: 'e3',
          category: ExpenseCategory.rent,
          amount: 2500,
          date: DateTime(2026, 12, 1),
          createdBy: 'admin-1',
        ),
      ],
      activeSubscriptions: 20,
      expiringSubscriptions: 3,
      traineesCount: 25,
      trainersCount: 4,
      liveOccupancy: 6,
      todayAttendance: 12,
    );

    expect(filled.revenue, 8400);
    expect(filled.expenses, 4000);
    expect(filled.netProfit, 4400);
    expect(filled.electricityKwh, 4820);
    expect(filled.electricityCost, 1200);
    expect(filled.waterM3, 148);
    expect(filled.waterCost, 300);
    expect(filled.isEmptyMonth, isFalse);
  });

  test('CairoTime.monthBoundsUtc computes exact Africa/Cairo month boundaries', () {
    final decBounds = CairoTime.monthBoundsUtc(2026, 12);
    // Dec 1 00:00 Cairo (UTC+2) == Nov 30 22:00 UTC
    expect(decBounds.startUtc, DateTime.utc(2026, 11, 30, 22, 0));
    // Jan 1 00:00 Cairo (UTC+2) == Dec 31 22:00 UTC
    expect(decBounds.endUtc, DateTime.utc(2026, 12, 31, 22, 0));
  });

  test('ExpensesViewModel adds and edits expenses and updates totals', () async {
    final fakeExp = FakeExpenseRepository();
    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(admin)),
        expenseRepositoryProvider.overrideWithValue(fakeExp),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final vm = container.read(expensesViewModelProvider.notifier);
    final added = await vm.addExpense(
      category: ExpenseCategory.electricity,
      amount: 900,
      date: DateTime(2026, 12, 15),
      note: 'Dec bill',
      kwhReading: 4100,
    );
    expect(added, isTrue);
    expect(fakeExp.items.single.amount, 900);

    final edited = await vm.updateExpense(
      existing: fakeExp.items.single,
      category: ExpenseCategory.electricity,
      amount: 1050,
      date: DateTime(2026, 12, 15),
      note: 'Dec bill corrected',
      kwhReading: 4250,
    );
    expect(edited, isTrue);
    expect(fakeExp.items.single.amount, 1050);
    expect(fakeExp.items.single.kwhReading, 4250);
  });

  test('MaintenanceViewModel creates exactly one linked expense when cost > 0', () async {
    final fakeExp = FakeExpenseRepository();
    final fakeMaint = FakeMaintenanceRepository(fakeExp);
    const eq = EquipmentItem(
      id: 'eq-1',
      name: 'Treadmill #4',
      brand: 'LifeFitness',
    );

    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(admin)),
        maintenanceRepositoryProvider.overrideWithValue(fakeMaint),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final vm = container.read(maintenanceViewModelProvider.notifier);
    await vm.logMaintenance(
      equipment: eq,
      description: 'Belt lubrication',
      cost: 350,
      performedAt: DateTime(2026, 12, 25),
      nextServiceDate: DateTime(2027, 2, 25),
      newStatus: EquipmentStatus.working,
    );

    expect(fakeMaint.logs.length, 1);
    expect(fakeExp.items.length, 1);
    expect(fakeExp.items.single.category, ExpenseCategory.maintenance);
    expect(fakeExp.items.single.amount, 350);
    expect(fakeMaint.logs.single.linkedExpenseId, fakeExp.items.single.id);

    // Zero-cost inspection creates no expense.
    await vm.logMaintenance(
      equipment: eq,
      description: 'Routine inspection',
      cost: 0,
      performedAt: DateTime(2026, 12, 26),
      newStatus: EquipmentStatus.working,
    );
    expect(fakeMaint.logs.length, 2);
    expect(fakeExp.items.length, 1);
  });

  test('Route guards block Trainer and Trainee from Admin dashboard, expenses, and maintenance', () {
    const trainer = AppUser(
      uid: 'tr-1',
      name: 'Tariq',
      email: 't@elsafy.com',
      phone: '011',
      role: UserRole.trainer,
      active: true,
    );
    const trainee = AppUser(
      uid: 't-1',
      name: 'Omar',
      email: 'o@elsafy.com',
      phone: '012',
      role: UserRole.trainee,
      active: true,
    );

    for (final path in [
      RouteNames.adminDashboard,
      RouteNames.adminExpenses,
      RouteNames.adminMaintenance,
    ]) {
      expect(
        resolveAuthRedirect(authState: const AsyncData(trainer), location: path),
        RouteNames.trainerCheckIn,
      );
      expect(
        resolveAuthRedirect(authState: const AsyncData(trainee), location: path),
        RouteNames.traineeHome,
      );
    }
  });
}
