import 'package:elsafy_gym_app/core/errors/app_exception.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/discounts/data/models/discount.dart';
import 'package:elsafy_gym_app/features/discounts/data/repositories/discount_repository.dart';
import 'package:elsafy_gym_app/features/discounts/views/managers/discounts_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeDiscountRepository implements DiscountRepository {
  final List<Discount> items = [];

  @override
  Stream<List<Discount>> watchDiscounts() => Stream.value(items);

  @override
  Stream<List<Discount>> watchApplicableDiscounts(TraineeLevel level) =>
      Stream.value(
        items
            .where(
              (d) => DiscountCalculator.isApplicable(discount: d, level: level),
            )
            .toList(),
      );

  @override
  Future<void> createDiscount({
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
    required String createdBy,
  }) async {
    if (name.trim().isEmpty) {
      throw const ValidationFailure('Name required');
    }
    if (value <= 0 || (type == DiscountType.percentage && value > 100)) {
      throw const ValidationFailure('Invalid discount value');
    }
    items.add(
      Discount(
        id: 'disc-${items.length + 1}',
        name: name,
        type: type,
        value: value,
        startDate: startDate,
        endDate: endDate,
        appliesTo: appliesTo,
        createdBy: createdBy,
      ),
    );
  }

  @override
  Future<void> toggleActive(String discountId, bool active) async {
    final idx = items.indexWhere((d) => d.id == discountId);
    if (idx != -1) {
      items[idx] = items[idx].copyWith(active: active);
    }
  }
}

void main() {
  final now = DateTime(2026, 12, 30, 12, 0);

  Discount makeDiscount({
    DiscountType type = DiscountType.percentage,
    double value = 20,
    DiscountTarget appliesTo = DiscountTarget.both,
    DateTime? startDate,
    DateTime? endDate,
    bool active = true,
  }) {
    return Discount(
      id: 'd1',
      name: 'Promo',
      type: type,
      value: value,
      startDate: startDate ?? DateTime(2026, 12, 1),
      endDate: endDate ?? DateTime(2027, 1, 15),
      appliesTo: appliesTo,
      active: active,
      createdBy: 'admin-1',
    );
  }

  test('DiscountCalculator rejects expired, future, inactive, and wrong-level discounts', () {
    final expired = makeDiscount(
      startDate: DateTime(2026, 11, 1),
      endDate: DateTime(2026, 12, 15),
    );
    expect(
      DiscountCalculator.isApplicable(
        discount: expired,
        level: TraineeLevel.vip,
        now: now,
      ),
      isFalse,
    );

    final future = makeDiscount(
      startDate: DateTime(2027, 1, 1),
      endDate: DateTime(2027, 1, 31),
    );
    expect(
      DiscountCalculator.isApplicable(
        discount: future,
        level: TraineeLevel.vip,
        now: now,
      ),
      isFalse,
    );

    final vipOnly = makeDiscount(appliesTo: DiscountTarget.vip);
    expect(
      DiscountCalculator.isApplicable(
        discount: vipOnly,
        level: TraineeLevel.regular,
        now: now,
      ),
      isFalse,
    );
    expect(
      DiscountCalculator.isApplicable(
        discount: vipOnly,
        level: TraineeLevel.vip,
        now: now,
      ),
      isTrue,
    );

    final inactive = makeDiscount(active: false);
    expect(
      DiscountCalculator.isApplicable(
        discount: inactive,
        level: TraineeLevel.vip,
        now: now,
      ),
      isFalse,
    );
  });

  test('DiscountCalculator clamps over-price fixed discount so total is never negative', () {
    final overPriceFixed = makeDiscount(
      type: DiscountType.fixed,
      value: 2500,
    );
    final res = DiscountCalculator.applyDiscount(
      basePrice: 800,
      discount: overPriceFixed,
      level: TraineeLevel.vip,
      now: now,
    );
    expect(res.basePrice, 800);
    expect(res.discountAmount, 800);
    expect(res.finalAmount, 0);
  });

  test('DiscountCalculator applies percentage discount accurately', () {
    final pct = makeDiscount(
      type: DiscountType.percentage,
      value: 15,
    );
    final res = DiscountCalculator.applyDiscount(
      basePrice: 1000,
      discount: pct,
      level: TraineeLevel.regular,
      now: now,
    );
    expect(res.discountAmount, 150);
    expect(res.finalAmount, 850);
  });

  test('DiscountsViewModel creates discount when admin is signed in and rejects unauthenticated', () async {
    final fakeRepo = FakeDiscountRepository();
    final unauthContainer = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        discountRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(unauthContainer.dispose);

    final unauthOk = await unauthContainer
        .read(discountsViewModelProvider.notifier)
        .createDiscount(
          name: 'Test',
          type: DiscountType.fixed,
          value: 50,
          startDate: now,
          endDate: now.add(const Duration(days: 10)),
          appliesTo: DiscountTarget.both,
        );
    expect(unauthOk, isFalse);
    expect(unauthContainer.read(discountsViewModelProvider), isA<DiscountsError>());

    const admin = AppUser(
      uid: 'admin-1',
      name: 'Admin',
      email: 'admin@elsafy.com',
      phone: '010',
      role: UserRole.admin,
      active: true,
    );
    final adminContainer = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(admin)),
        discountRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(adminContainer.dispose);

    await adminContainer.read(authStateProvider.future);
    final ok = await adminContainer
        .read(discountsViewModelProvider.notifier)
        .createDiscount(
          name: 'Winter VIP',
          type: DiscountType.percentage,
          value: 20,
          startDate: now,
          endDate: now.add(const Duration(days: 15)),
          appliesTo: DiscountTarget.vip,
        );
    expect(ok, isTrue);
    expect(fakeRepo.items.length, 1);
    expect(fakeRepo.items.first.name, 'Winter VIP');
  });
}
