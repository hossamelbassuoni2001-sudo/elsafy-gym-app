import 'package:elsafy_gym_app/core/l10n/app_localizations.dart';
import 'package:elsafy_gym_app/core/router/app_router.dart';
import 'package:elsafy_gym_app/core/router/route_names.dart';
import 'package:elsafy_gym_app/core/theme/app_theme.dart';
import 'package:elsafy_gym_app/core/widgets/trainee_bottom_nav.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/models/upgrade_request.dart';
import 'package:elsafy_gym_app/features/subscriptions/data/repositories/upgrade_request_repository.dart';
import 'package:elsafy_gym_app/features/subscriptions/views/managers/upgrade_request_view_model.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class FakeUpgradeRequestRepository implements UpgradeRequestRepository {
  FakeUpgradeRequestRepository({this.recalculatedConfirmAmount = 250});

  final double recalculatedConfirmAmount;
  String? cancelledId;
  String? rejectedId;
  UpgradeRequest? lastConfirmed;

  @override
  Stream<List<UpgradeRequest>> watchMyRequests(String traineeId) =>
      Stream.value(const []);

  @override
  Stream<List<UpgradeRequest>> watchPendingRequests() =>
      Stream.value(const []);

  @override
  Future<UpgradeRequest> createRequest({
    required AppUser trainee,
    required UpgradeType type,
    int durationMonths = 1,
  }) async {
    return UpgradeRequest(
      id: 'req-1',
      requestCode: 'REQ-4821',
      traineeId: trainee.uid,
      traineeName: trainee.name,
      type: type,
      durationMonths: durationMonths,
      estimatedAmount: 150,
      status: UpgradeRequestStatus.pending,
      requestedAt: DateTime.now(),
    );
  }

  @override
  Future<void> cancelRequest(String requestId) async {
    cancelledId = requestId;
  }

  @override
  Future<double> confirmRequest({
    required UpgradeRequest request,
    required String trainerUid,
    required String trainerName,
  }) async {
    lastConfirmed = request;
    // Simulates server-side recalculation ignoring client's estimatedAmount.
    return recalculatedConfirmAmount;
  }

  @override
  Future<void> rejectRequest({
    required String requestId,
    required String trainerUid,
  }) async {
    rejectedId = requestId;
  }
}

void main() {
  final regularTrainee = AppUser(
    uid: 'm1',
    name: 'Faisal',
    email: 'faisal@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.regular,
    subscriptionEndDate: DateTime.now().add(const Duration(days: 15)),
  );
  const vipTrainee = AppUser(
    uid: 'm2',
    name: 'Omar',
    email: 'omar@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
  );
  const trainer = AppUser(
    uid: 't1',
    name: 'Coach Tariq',
    email: 'tariq@elsafy.app',
    role: UserRole.trainer,
  );

  test('VipUpgradePricing computes remainingDays and renewAsVip with discount',
      () {
    final now = DateTime(2026, 12, 30);
    final rem = VipUpgradePricing.computeRemainingDaysPrice(
      subscriptionEndDate: DateTime(2027, 1, 14), // 15 days left
      regularMonthly: 300,
      vipMonthly: 500,
      discountPercent: 10,
      now: now,
    );
    // (500 - 300)/30 * 15 = 100, minus 10% = 90
    expect(rem, 90);

    final renew = VipUpgradePricing.computeRenewAsVipPrice(
      durationMonths: 3,
      vipMonthly: 500,
      discountPercent: 20,
    );
    // 1500 - 20% = 1200
    expect(renew, 1200);
  });

  test('UpgradeRequestViewModel submits, cancels, and trainer recalculates',
      () async {
    final repo = FakeUpgradeRequestRepository(recalculatedConfirmAmount: 250);
    final traineeContainer = ProviderContainer(
      overrides: [
        upgradeRequestRepositoryProvider.overrideWithValue(repo),
        authStateProvider.overrideWith((ref) => Stream.value(regularTrainee)),
      ],
    );
    addTearDown(traineeContainer.dispose);
    await traineeContainer.read(authStateProvider.future);

    await traineeContainer
        .read(upgradeRequestViewModelProvider.notifier)
        .submitRequest(type: UpgradeType.remainingDays);
    final created = traineeContainer.read(upgradeRequestViewModelProvider);
    expect(created, isA<UpgradeRequestCreated>());
    final req = (created as UpgradeRequestCreated).request;

    await traineeContainer
        .read(upgradeRequestViewModelProvider.notifier)
        .cancelPendingRequest(req.id);
    expect(repo.cancelledId, req.id);

    // Trainer confirmation recalculates price independently of client estimate.
    final trainerContainer = ProviderContainer(
      overrides: [
        upgradeRequestRepositoryProvider.overrideWithValue(repo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(trainerContainer.dispose);
    await trainerContainer.read(authStateProvider.future);

    final tamperedRequest = req.copyWith(estimatedAmount: 1);
    await trainerContainer
        .read(upgradeRequestViewModelProvider.notifier)
        .confirmByTrainer(tamperedRequest);
    final confirmed = trainerContainer.read(upgradeRequestViewModelProvider);
    expect(confirmed, isA<UpgradeActionCompleted>());
    expect((confirmed as UpgradeActionCompleted).confirmedAmount, 250);
  });

  test('Regular trainee cannot access VIP practices route', () {
    expect(
      resolveAuthRedirect(
        authState: AsyncData(regularTrainee),
        location: RouteNames.traineePracticesPlaceholder,
      ),
      RouteNames.traineeHome,
    );
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(vipTrainee),
        location: RouteNames.traineePracticesPlaceholder,
      ),
      isNull,
    );
  });

  testWidgets('TraineeBottomNav hides Practices for Regular and shows for VIP',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        locale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: const Scaffold(
          bottomNavigationBar: TraineeBottomNav(currentIndex: 0, isVip: false),
        ),
      ),
    );
    expect(find.text('Practices'), findsNothing);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        locale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: const Scaffold(
          bottomNavigationBar: TraineeBottomNav(currentIndex: 0, isVip: true),
        ),
      ),
    );
    expect(find.text('Practices'), findsOneWidget);
  });

  test('Trainer confirming upgrade uses stored price, not fake price sent by trainee',
      () async {
    // Fake repo returns stored recalculated price (250 EGP) regardless of
    // trainee's tampered estimatedAmount (1 EGP).
    final fakeRepo = FakeUpgradeRequestRepository(recalculatedConfirmAmount: 250);
    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
        upgradeRequestRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    await container.read(authStateProvider.future);
    final tamperedRequest = UpgradeRequest(
      id: 'req-tampered',
      requestCode: 'REQ-9999',
      traineeId: regularTrainee.uid,
      traineeName: regularTrainee.name,
      type: UpgradeType.renewAsVip,
      durationMonths: 1,
      estimatedAmount: 1, // Fake client price
      status: UpgradeRequestStatus.pending,
      requestedAt: DateTime.now(),
    );

    await container
        .read(upgradeRequestViewModelProvider.notifier)
        .confirmByTrainer(tamperedRequest);

    final state = container.read(upgradeRequestViewModelProvider);
    expect(state, isA<UpgradeActionCompleted>());
    expect((state as UpgradeActionCompleted).confirmedAmount, 250);
    expect((state).confirmedAmount, isNot(1));
  });
}
