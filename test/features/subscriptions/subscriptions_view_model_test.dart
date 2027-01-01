import 'dart:async';

import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/models/level_change_log.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/models/subscription.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/models/subscription_creation_result.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/repositories/subscription_repository.dart';
import 'package:elsafy_gym_app/features/subscriptions/views/managers/new_subscription_view_model.dart';
import 'package:elsafy_gym_app/features/subscriptions/views/managers/subscriptions_list_view_model.dart';
import 'package:elsafy_gym_app/features/subscriptions/views/managers/trainee_details_view_model.dart';
import 'package:elsafy_gym_app/features/subscriptions/views/managers/trainees_list_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeSubscriptionRepository implements SubscriptionRepository {
  TraineeLevel? lastChangedToLevel;
  double? lastPriceDifference;
  String? lastChangedBy;
  bool createdCalled = false;
  bool renewCalled = false;

  @override
  Stream<List<AppUser>> watchTrainees() => Stream.value(const []);

  @override
  Stream<AppUser?> watchTrainee(String traineeId) => Stream.value(null);

  @override
  Stream<List<Subscription>> watchSubscriptions() => Stream.value(const []);

  @override
  Stream<Subscription?> watchSubscription(String subscriptionId) =>
      Stream.value(null);

  @override
  Stream<List<Subscription>> watchTraineeSubscriptions(String traineeId) =>
      Stream.value(const []);

  @override
  Stream<List<LevelChangeLog>> watchLevelChanges(String traineeId) =>
      Stream.value(const []);

  @override
  Future<SubscriptionCreationResult> createTraineeWithSubscription({
    required String name,
    required String email,
    required String phone,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    createdCalled = true;
    final trainee = AppUser(
      uid: 'new-1',
      name: name,
      email: email,
      phone: phone,
      role: UserRole.trainee,
      level: level,
      qrToken: 'qr-token',
      checkInCode: '914208',
    );
    final now = DateTime.now();
    final sub = Subscription(
      id: 'sub-1',
      traineeId: trainee.uid,
      traineeName: name,
      level: level,
      durationMonths: durationMonths,
      startDate: now,
      endDate: now.add(Duration(days: durationMonths * 30)),
      basePrice: basePrice,
      discountAmount: discountAmount,
      finalAmount: finalAmount,
      recordedBy: recordedBy,
      recordedByName: recordedByName,
    );
    return SubscriptionCreationResult(
      trainee: trainee,
      subscription: sub,
      temporaryPassword: 'ES-1234',
    );
  }

  @override
  Future<SubscriptionCreationResult> renewSubscription({
    required AppUser trainee,
    required TraineeLevel level,
    required int durationMonths,
    required double basePrice,
    required double discountAmount,
    required double finalAmount,
    String? discountId,
    String? discountTitle,
    required String recordedBy,
    required String recordedByName,
  }) async {
    renewCalled = true;
    final now = DateTime.now();
    final sub = Subscription(
      id: 'sub-2',
      traineeId: trainee.uid,
      traineeName: trainee.name,
      level: level,
      durationMonths: durationMonths,
      startDate: now,
      endDate: now.add(Duration(days: durationMonths * 30)),
      basePrice: basePrice,
      discountAmount: discountAmount,
      finalAmount: finalAmount,
      recordedBy: recordedBy,
      recordedByName: recordedByName,
      isRenewal: true,
    );
    return SubscriptionCreationResult(trainee: trainee, subscription: sub);
  }

  @override
  Future<void> changeTraineeLevel({
    required AppUser trainee,
    required TraineeLevel toLevel,
    required double priceDifference,
    required String changedBy,
    required String changedByName,
  }) async {
    lastChangedToLevel = toLevel;
    lastPriceDifference = priceDifference;
    lastChangedBy = changedBy;
  }
}

void main() {
  const trainer = AppUser(
    uid: 'trainer-1',
    name: 'Coach Tariq',
    email: 'tariq@elsafy.app',
    role: UserRole.trainer,
  );

  final regularTrainee = AppUser(
    uid: 'm1',
    name: 'Faisal',
    email: 'faisal@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.regular,
    checkInCode: '772105',
    subscriptionEndDate: DateTime.now().add(const Duration(days: 15)),
  );

  const vipTrainee = AppUser(
    uid: 'm2',
    name: 'Omar',
    email: 'omar@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
    checkInCode: '482910',
  );

  test('NewSubscriptionViewModel creates trainee subscription in EGP',
      () async {
    final fakeRepo = FakeSubscriptionRepository();
    final container = ProviderContainer(
      overrides: [
        subscriptionRepositoryProvider.overrideWithValue(fakeRepo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    await container
        .read(newSubscriptionViewModelProvider.notifier)
        .createNewTraineeSubscription(
          name: 'Yazeed',
          email: 'yazeed@elsafy.app',
          phone: '+201000000000',
          level: TraineeLevel.vip,
          durationMonths: 3,
        );

    final state = container.read(newSubscriptionViewModelProvider);
    expect(fakeRepo.createdCalled, isTrue);
    expect(state, isA<NewSubscriptionSuccess>());
    final res = (state as NewSubscriptionSuccess).result;
    expect(res.subscription.basePrice, 1500);
    expect(res.temporaryPassword, 'ES-1234');
  });

  test('TraineeDetailsViewModel records price difference on Regular -> VIP',
      () async {
    final fakeRepo = FakeSubscriptionRepository();
    final container = ProviderContainer(
      overrides: [
        subscriptionRepositoryProvider.overrideWithValue(fakeRepo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    await container.read(traineeDetailsViewModelProvider.notifier).changeLevel(
          trainee: regularTrainee,
          toLevel: TraineeLevel.vip,
        );

    expect(fakeRepo.lastChangedToLevel, TraineeLevel.vip);
    expect(fakeRepo.lastChangedBy, 'trainer-1');
    expect(fakeRepo.lastPriceDifference, greaterThan(0));
  });

  test('TraineesListViewModel filters by tier and search query', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final vm = container.read(traineesListViewModelProvider.notifier);
    vm.setTier(TraineeTierFilter.vip);
    final vipOnly = vm.filterTrainees([regularTrainee, vipTrainee]);
    expect(vipOnly.map((e) => e.uid), ['m2']);

    vm.setTier(TraineeTierFilter.all);
    vm.setQuery('772105');
    final byCode = vm.filterTrainees([regularTrainee, vipTrainee]);
    expect(byCode.map((e) => e.uid), ['m1']);
  });

  test('SubscriptionsListViewModel filters expired and expiring', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final now = DateTime.now();
    final activeSub = Subscription(
      id: 's1',
      traineeId: 'm1',
      traineeName: 'Omar',
      level: TraineeLevel.vip,
      durationMonths: 1,
      startDate: now.subtract(const Duration(days: 5)),
      endDate: now.add(const Duration(days: 25)),
      basePrice: 500,
      finalAmount: 500,
      recordedBy: 't1',
      recordedByName: 'Tariq',
    );
    final expiredSub = Subscription(
      id: 's2',
      traineeId: 'm2',
      traineeName: 'Noura',
      level: TraineeLevel.regular,
      durationMonths: 1,
      startDate: now.subtract(const Duration(days: 40)),
      endDate: now.subtract(const Duration(days: 10)),
      basePrice: 300,
      finalAmount: 300,
      recordedBy: 't1',
      recordedByName: 'Tariq',
    );

    final vm = container.read(subscriptionsListViewModelProvider.notifier);
    vm.setFilter(SubscriptionListFilter.expired);
    expect(
      vm.filterSubscriptions([activeSub, expiredSub]).map((e) => e.id),
      ['s2'],
    );
  });

  test('SubscriptionStatusRules handles null, expired, and boundary dates (0, 1, 7, 8 days)',
      () {
    final now = DateTime(2026, 12, 30, 12, 0);

    // null endDate
    expect(SubscriptionStatusRules.daysLeft(null, now), 0);
    expect(SubscriptionStatusRules.isExpired(null, now), isTrue);
    expect(SubscriptionStatusRules.isExpiringSoon(null, now), isFalse);

    // expired (< now)
    final past = now.subtract(const Duration(days: 2));
    expect(SubscriptionStatusRules.daysLeft(past, now), 0);
    expect(SubscriptionStatusRules.isExpired(past, now), isTrue);
    expect(SubscriptionStatusRules.isExpiringSoon(past, now), isFalse);

    // 0 days (exact now -> not isBefore, daysLeft == 0, expiringSoon == true)
    expect(SubscriptionStatusRules.daysLeft(now, now), 0);
    expect(SubscriptionStatusRules.isExpired(now, now), isFalse);
    expect(SubscriptionStatusRules.isExpiringSoon(now, now), isTrue);

    // 1 day left
    final oneDay = now.add(const Duration(days: 1));
    expect(SubscriptionStatusRules.daysLeft(oneDay, now), 1);
    expect(SubscriptionStatusRules.isExpired(oneDay, now), isFalse);
    expect(SubscriptionStatusRules.isExpiringSoon(oneDay, now), isTrue);

    // 7 days left (inclusive boundary)
    final sevenDays = now.add(const Duration(days: 7));
    expect(SubscriptionStatusRules.daysLeft(sevenDays, now), 7);
    expect(SubscriptionStatusRules.isExpired(sevenDays, now), isFalse);
    expect(SubscriptionStatusRules.isExpiringSoon(sevenDays, now), isTrue);

    // 8 days left (not expiring soon)
    final eightDays = now.add(const Duration(days: 8));
    expect(SubscriptionStatusRules.daysLeft(eightDays, now), 8);
    expect(SubscriptionStatusRules.isExpired(eightDays, now), isFalse);
    expect(SubscriptionStatusRules.isExpiringSoon(eightDays, now), isFalse);

    // Subscription model delegates to the same rules
    final sub = Subscription(
      id: 's3',
      traineeId: 'm3',
      traineeName: 'Hana',
      level: TraineeLevel.vip,
      durationMonths: 1,
      startDate: now.subtract(const Duration(days: 23)),
      endDate: sevenDays,
      basePrice: 500,
      finalAmount: 500,
      recordedBy: 't1',
      recordedByName: 'Tariq',
    );
    expect(sub.daysLeft(now), 7);
    expect(sub.isExpired(now), isFalse);
    expect(sub.isExpiringSoon(now), isTrue);
  });
}
