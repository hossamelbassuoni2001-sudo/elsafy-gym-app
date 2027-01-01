import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../data/models/expense.dart';
import '../../data/repositories/expense_repository.dart';

class ExpensesFilter {
  const ExpensesFilter({
    required this.year,
    required this.month,
    this.category,
  });

  final int year;
  final int month;
  final ExpenseCategory? category;

  ExpensesFilter copyWith({
    int? year,
    int? month,
    ExpenseCategory? category,
    bool clearCategory = false,
  }) {
    return ExpensesFilter(
      year: year ?? this.year,
      month: month ?? this.month,
      category: clearCategory ? null : (category ?? this.category),
    );
  }
}

class ExpensesFilterNotifier extends Notifier<ExpensesFilter> {
  @override
  ExpensesFilter build() {
    final now = CairoTime.now();
    return ExpensesFilter(year: now.year, month: now.month);
  }

  void setMonth(int year, int month) {
    state = state.copyWith(year: year, month: month);
  }

  void setCategory(ExpenseCategory? category) {
    state = category == null
        ? state.copyWith(clearCategory: true)
        : state.copyWith(category: category);
  }
}

final expensesFilterProvider =
    NotifierProvider<ExpensesFilterNotifier, ExpensesFilter>(
  ExpensesFilterNotifier.new,
);

final monthlyExpensesProvider = StreamProvider.autoDispose<List<Expense>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  final filter = ref.watch(expensesFilterProvider);
  return ref
      .watch(expenseRepositoryProvider)
      .watchExpensesForMonth(year: filter.year, month: filter.month)
      .map((list) {
    if (filter.category == null) return list;
    return list.where((e) => e.category == filter.category).toList();
  });
});

sealed class ExpensesActionState {
  const ExpensesActionState();
}

final class ExpensesIdle extends ExpensesActionState {
  const ExpensesIdle();
}

final class ExpensesSubmitting extends ExpensesActionState {
  const ExpensesSubmitting();
}

final class ExpensesSuccess extends ExpensesActionState {
  const ExpensesSuccess();
}

final class ExpensesError extends ExpensesActionState {
  const ExpensesError(this.error);
  final AppException error;
}

class ExpensesViewModel extends Notifier<ExpensesActionState> {
  @override
  ExpensesActionState build() => const ExpensesIdle();

  Future<bool> addExpense({
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  }) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const ExpensesError(PermissionFailure());
      return false;
    }

    state = const ExpensesSubmitting();
    try {
      await ref.read(expenseRepositoryProvider).addExpense(
            category: category,
            amount: amount,
            date: date,
            note: note,
            kwhReading: kwhReading,
            m3Reading: m3Reading,
            createdBy: admin.uid,
          );
      state = const ExpensesSuccess();
      return true;
    } on AppException catch (e) {
      state = ExpensesError(e);
      return false;
    } catch (e) {
      state = ExpensesError(UnknownFailure(e.toString()));
      return false;
    }
  }

  Future<bool> updateExpense({
    required Expense existing,
    required ExpenseCategory category,
    required double amount,
    required DateTime date,
    required String note,
    double? kwhReading,
    double? m3Reading,
  }) async {
    final admin = ref.read(authStateProvider).valueOrNull;
    if (admin == null) {
      state = const ExpensesError(PermissionFailure());
      return false;
    }

    state = const ExpensesSubmitting();
    try {
      await ref.read(expenseRepositoryProvider).updateExpense(
            existing: existing,
            category: category,
            amount: amount,
            date: date,
            note: note,
            kwhReading: kwhReading,
            m3Reading: m3Reading,
          );
      state = const ExpensesSuccess();
      return true;
    } on AppException catch (e) {
      state = ExpensesError(e);
      return false;
    } catch (e) {
      state = ExpensesError(UnknownFailure(e.toString()));
      return false;
    }
  }
}

final expensesViewModelProvider =
    NotifierProvider<ExpensesViewModel, ExpensesActionState>(
  ExpensesViewModel.new,
);
