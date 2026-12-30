import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../auth/data/models/user_role.dart';

part 'discount.freezed.dart';
part 'discount.g.dart';

enum DiscountType {
  percentage('percentage'),
  fixed('fixed');

  const DiscountType(this.value);
  final String value;

  static DiscountType fromString(String? value) {
    return DiscountType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DiscountType.percentage,
    );
  }
}

enum DiscountTarget {
  regular('regular'),
  vip('vip'),
  both('both');

  const DiscountTarget(this.value);
  final String value;

  static DiscountTarget fromString(String? value) {
    return DiscountTarget.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DiscountTarget.both,
    );
  }
}

@freezed
abstract class Discount with _$Discount {
  const Discount._();

  const factory Discount({
    required String id,
    required String name,
    required DiscountType type,
    required double value,
    required DateTime startDate,
    required DateTime endDate,
    required DiscountTarget appliesTo,
    @Default(true) bool active,
    required String createdBy,
    DateTime? createdAt,
  }) = _Discount;

  factory Discount.fromJson(Map<String, dynamic> json) =>
      _$DiscountFromJson(json);
}

/// Pure domain pricing calculator enforcing:
/// - active status & inclusive date range (`startDate`..`endDate`)
/// - target level (`regular`, `vip`, or `both`)
/// - one discount per payment
/// - non-negative final amount
abstract final class DiscountCalculator {
  static bool isApplicable({
    required Discount discount,
    required TraineeLevel level,
    DateTime? now,
  }) {
    if (!discount.active) return false;
    final ref = now ?? DateTime.now();
    final start = DateTime(
      discount.startDate.year,
      discount.startDate.month,
      discount.startDate.day,
    );
    final end = DateTime(
      discount.endDate.year,
      discount.endDate.month,
      discount.endDate.day,
      23,
      59,
      59,
      999,
    );
    if (ref.isBefore(start) || ref.isAfter(end)) {
      return false;
    }

    switch (discount.appliesTo) {
      case DiscountTarget.both:
        return true;
      case DiscountTarget.regular:
        return level == TraineeLevel.regular;
      case DiscountTarget.vip:
        return level == TraineeLevel.vip;
    }
  }

  static ({double basePrice, double discountAmount, double finalAmount})
      applyDiscount({
    required double basePrice,
    required Discount? discount,
    required TraineeLevel level,
    DateTime? now,
  }) {
    final safeBase = basePrice < 0 ? 0.0 : basePrice;
    if (discount == null ||
        !isApplicable(discount: discount, level: level, now: now)) {
      return (basePrice: safeBase, discountAmount: 0.0, finalAmount: safeBase);
    }

    final double rawDiscount;
    if (discount.type == DiscountType.percentage) {
      final pct = discount.value.clamp(0.0, 100.0);
      rawDiscount = (safeBase * (pct / 100.0)).roundToDouble();
    } else {
      rawDiscount = discount.value < 0 ? 0.0 : discount.value;
    }

    final clampedDiscount = rawDiscount.clamp(0.0, safeBase).toDouble();
    final finalAmount = (safeBase - clampedDiscount).clamp(0.0, safeBase).toDouble();
    return (
      basePrice: safeBase,
      discountAmount: clampedDiscount,
      finalAmount: finalAmount,
    );
  }

  static Discount? bestApplicableDiscount({
    required List<Discount> discounts,
    required double basePrice,
    required TraineeLevel level,
    DateTime? now,
  }) {
    Discount? best;
    double bestSaved = 0;
    for (final d in discounts) {
      if (!isApplicable(discount: d, level: level, now: now)) continue;
      final res = applyDiscount(
        basePrice: basePrice,
        discount: d,
        level: level,
        now: now,
      );
      if (res.discountAmount > bestSaved) {
        bestSaved = res.discountAmount;
        best = d;
      }
    }
    return best;
  }
}
