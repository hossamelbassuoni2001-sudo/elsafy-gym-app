import 'dart:async';
import 'dart:io';

import 'package:elsafy_gym_app/core/router/app_router.dart';
import 'package:elsafy_gym_app/core/router/route_names.dart';
import 'package:elsafy_gym_app/core/services/local_notification_service.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:elsafy_gym_app/features/practices/data/models/practice_plan.dart';
import 'package:elsafy_gym_app/features/practices/data/repositories/practice_repository.dart';
import 'package:elsafy_gym_app/features/practices/views/managers/practice_builder_view_model.dart';
import 'package:elsafy_gym_app/features/practices/views/managers/vip_practices_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakePracticeNotificationService implements LocalNotificationService {
  final List<String> shownTitles = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> scheduleCheckoutReminder({
    required String attendanceId,
    required DateTime triggerAt,
    required String title,
    required String body,
  }) async {}

  @override
  Future<void> cancelCheckoutReminder(String attendanceId) async {}

  @override
  Future<void> showInAppNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    shownTitles.add(title);
  }

  @override
  Future<void> scheduleExpiryReminders({
    required String userId,
    required DateTime subscriptionEndDate,
    required String title7d,
    required String body7d,
    required String title1d,
    required String body1d,
  }) async {}

  @override
  Future<void> cancelExpiryReminders(String userId) async {}
}

class FakePracticeRepository implements PracticeRepository {
  final _myController = StreamController<List<PracticePlan>>.broadcast();
  List<AppUser> lastSentTrainees = [];
  String? lastMarkedId;
  bool? lastMarkedDone;

  void emitMyPractices(List<PracticePlan> items) => _myController.add(items);

  @override
  Stream<List<PracticePlan>> watchSentPractices(String trainerId) =>
      Stream.value(const []);

  @override
  Stream<List<PracticePlan>> watchMyPractices(String traineeId) =>
      _myController.stream;

  @override
  Stream<PracticePlan?> watchPractice(String practiceId) => Stream.value(null);

  @override
  Future<void> sendPracticeToTrainees({
    required List<AppUser> trainees,
    required String trainerId,
    required String trainerName,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
  }) async {
    lastSentTrainees = trainees;
  }

  @override
  Future<void> markPracticeDone({
    required String practiceId,
    required bool isDone,
  }) async {
    lastMarkedId = practiceId;
    lastMarkedDone = isDone;
  }
}

void main() {
  const trainer = AppUser(
    uid: 't1',
    name: 'Coach Tariq',
    email: 'tariq@elsafy.app',
    role: UserRole.trainer,
  );
  const vip1 = AppUser(
    uid: 'm1',
    name: 'Omar',
    email: 'omar@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
  );
  const vip2 = AppUser(
    uid: 'm2',
    name: 'Lina',
    email: 'lina@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
  );
  const regular = AppUser(
    uid: 'm3',
    name: 'Faisal',
    email: 'faisal@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.regular,
  );

  test('isValidHttpsVideoUrl accepts only valid https URLs or empty', () {
    expect(isValidHttpsVideoUrl(null), isTrue);
    expect(isValidHttpsVideoUrl(''), isTrue);
    expect(isValidHttpsVideoUrl('https://elsafy.app/clips/press'), isTrue);
    expect(isValidHttpsVideoUrl('http://elsafy.app/clips/press'), isFalse);
    expect(isValidHttpsVideoUrl('javascript:alert(1)'), isFalse);
    expect(isValidHttpsVideoUrl('not-a-url'), isFalse);
  });

  test('PracticeBuilderViewModel rejects http video and sends to multiple VIPs',
      () async {
    final repo = FakePracticeRepository();
    final container = ProviderContainer(
      overrides: [
        practiceRepositoryProvider.overrideWithValue(repo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final vm = container.read(practiceBuilderViewModelProvider.notifier);

    await vm.sendPractice(
      trainees: [vip1, vip2],
      title: 'Upper Body Power',
      scheduledDate: DateTime(2026, 12, 30),
      exercises: const [
        PracticeExercise(
          name: 'Bench Press',
          videoUrl: 'http://insecure.example.com/v.mp4',
        ),
      ],
    );
    expect(
      container.read(practiceBuilderViewModelProvider),
      isA<PracticeBuilderError>(),
    );

    vm.reset();
    await vm.sendPractice(
      trainees: [vip1, vip2],
      title: 'Upper Body Power',
      scheduledDate: DateTime(2026, 12, 30),
      exercises: const [
        PracticeExercise(
          name: 'Bench Press',
          videoUrl: 'https://elsafy.app/clips/bench',
        ),
      ],
    );
    expect(
      container.read(practiceBuilderViewModelProvider),
      isA<PracticeBuilderSuccess>(),
    );
    expect(repo.lastSentTrainees.map((e) => e.uid), ['m1', 'm2']);
  });

  test('VipPracticesViewModel notifies on live practice & toggles done',
      () async {
    final repo = FakePracticeRepository();
    final notifications = FakePracticeNotificationService();
    final container = ProviderContainer(
      overrides: [
        practiceRepositoryProvider.overrideWithValue(repo),
        localNotificationServiceProvider.overrideWithValue(notifications),
        authStateProvider.overrideWith((ref) => Stream.value(vip1)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final sub = container.listen(myPracticesProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(const Duration(milliseconds: 20));

    final p1 = PracticePlan(
      id: 'p1',
      traineeId: 'm1',
      traineeName: 'Omar',
      trainerId: 't1',
      trainerName: 'Coach Tariq',
      title: 'Leg Day',
      scheduledDate: DateTime(2026, 12, 29),
      exercises: const [],
    );
    repo.emitMyPractices([p1]);
    await Future<void>.delayed(const Duration(milliseconds: 20));

    final p2 = p1.copyWith(id: 'p2', title: 'Upper Body Power');
    repo.emitMyPractices([p2, p1]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(notifications.shownTitles, ['Upper Body Power']);

    await container
        .read(vipPracticesViewModelProvider.notifier)
        .toggleDone(p2);
    expect(repo.lastMarkedId, 'p2');
    expect(repo.lastMarkedDone, isTrue);
  });

  test('Regular / downgraded trainee is blocked from practices route & rules',
      () {
    expect(
      resolveAuthRedirect(
        authState: const AsyncData(regular),
        location: RouteNames.traineePractices,
      ),
      RouteNames.traineeHome,
    );

    final rules = File('firestore.rules').readAsStringSync();
    expect(rules, contains('function isActiveVipTrainee()'));
    expect(rules, contains("me.level == 'vip'"));
    expect(rules, contains('me.subscriptionEndDate >= request.time'));
    expect(rules, contains('resource.data.traineeId == request.auth.uid'));
    expect(rules, contains("affectedKeys().hasOnly(['isDone', 'doneAt'])"));
  });
}
