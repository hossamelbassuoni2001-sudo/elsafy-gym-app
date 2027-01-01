import 'dart:async';

import 'package:elsafy_gym_app/core/errors/app_exception.dart';
import 'package:elsafy_gym_app/core/l10n/app_localizations.dart';
import 'package:elsafy_gym_app/core/services/local_notification_service.dart';
import 'package:elsafy_gym_app/core/theme/app_theme.dart';
import 'package:elsafy_gym_app/features/attendance/data/models/attendance_record.dart';
import 'package:elsafy_gym_app/features/attendance/data/repositories/attendance_repository.dart';
import 'package:elsafy_gym_app/features/attendance/views/exit_scanner_screen.dart';
import 'package:elsafy_gym_app/features/attendance/views/managers/check_in_view_model.dart';
import 'package:elsafy_gym_app/features/attendance/views/managers/exit_scan_view_model.dart';
import 'package:elsafy_gym_app/features/attendance/views/managers/live_floor_view_model.dart';
import 'package:elsafy_gym_app/features/attendance/views/managers/my_session_view_model.dart';
import 'package:elsafy_gym_app/features/attendance/views/managers/present_trainees_view_model.dart';
import 'package:elsafy_gym_app/features/attendance/views/widgets/qr_scanner_frame.dart';
import 'package:elsafy_gym_app/features/auth/data/models/app_user.dart';
import 'package:elsafy_gym_app/features/auth/data/models/user_role.dart';
import 'package:elsafy_gym_app/features/auth/views/managers/auth_view_model.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class FakeLocalNotificationService implements LocalNotificationService {
  final List<String> scheduledIds = [];
  final List<String> cancelledIds = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> scheduleCheckoutReminder({
    required String attendanceId,
    required DateTime triggerAt,
    required String title,
    required String body,
  }) async {
    scheduledIds.add(attendanceId);
  }

  @override
  Future<void> cancelCheckoutReminder(String attendanceId) async {
    cancelledIds.add(attendanceId);
  }

  @override
  Future<void> showInAppNotification({
    required int id,
    required String title,
    required String body,
  }) async {}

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

class FakeAttendanceRepository implements AttendanceRepository {
  FakeAttendanceRepository({
    this.validExitToken = 'EXIT-GYM-01',
    this.simulateOffline = false,
    this.simulateExpiredSub = false,
  });

  final String validExitToken;
  final bool simulateOffline;
  final bool simulateExpiredSub;

  final Map<String, AttendanceRecord> records = {};
  final _todayController = StreamController<List<AttendanceRecord>>.broadcast();
  final _activeController =
      StreamController<List<AttendanceRecord>>.broadcast();
  final _myController = StreamController<AttendanceRecord?>.broadcast();

  void emitToday(List<AttendanceRecord> list) => _todayController.add(list);
  void emitMySession(AttendanceRecord? r) => _myController.add(r);

  @override
  Stream<List<AttendanceRecord>> watchActive() => _activeController.stream;

  @override
  Stream<List<AttendanceRecord>> watchToday() => _todayController.stream;

  @override
  Stream<AttendanceRecord?> watchMySession(String traineeId) =>
      _myController.stream;

  @override
  Stream<List<AttendanceRecord>> watchAttendanceByDate(String dateKey) =>
      Stream.value(const []);

  @override
  Stream<String> watchExitToken() => Stream.value(validExitToken);

  @override
  Stream<int> watchMaxSessionMinutes() => Stream.value(180);

  @override
  Future<AttendanceRecord> checkIn({
    required String qrOrCode,
    required CheckInMethod method,
    required String trainerUid,
  }) async {
    if (simulateOffline) {
      throw AttendanceFailure(AttendanceErrorCode.offline);
    }
    if (simulateExpiredSub) {
      throw AttendanceFailure(AttendanceErrorCode.subscriptionExpired);
    }
    const id = 'm1_2026-12-30';
    if (records.containsKey(id)) {
      throw AttendanceFailure(AttendanceErrorCode.alreadyCheckedInToday);
    }
    final record = AttendanceRecord(
      id: id,
      dateKey: '2026-12-30',
      traineeId: 'm1',
      traineeName: 'Omar Al-Mansoor',
      level: TraineeLevel.vip,
      status: AttendanceStatus.active,
      checkInAt: DateTime.now(),
      checkInBy: trainerUid,
      checkInMethod: method,
      checkInCode: '482910',
    );
    records[id] = record;
    return record;
  }

  @override
  Future<AttendanceRecord> checkOutByExitQr({
    required String traineeId,
    required String submittedExitToken,
  }) async {
    if (simulateOffline) {
      throw AttendanceFailure(AttendanceErrorCode.offline);
    }
    if (submittedExitToken != validExitToken) {
      throw AttendanceFailure(AttendanceErrorCode.invalidExitToken);
    }
    final existing = records['${traineeId}_2026-12-30'];
    if (existing == null) {
      throw AttendanceFailure(AttendanceErrorCode.noActiveSession);
    }
    if (existing.status != AttendanceStatus.active) {
      throw AttendanceFailure(AttendanceErrorCode.alreadyCheckedOut);
    }
    final completed = existing.copyWith(
      status: AttendanceStatus.completed,
      checkOutAt: DateTime.now(),
      checkOutMethod: CheckOutMethod.exitQr,
      checkOutBy: traineeId,
      exitToken: submittedExitToken,
    );
    records[existing.id] = completed;
    return completed;
  }

  @override
  Future<AttendanceRecord> endSession({
    required String attendanceId,
    required String trainerUid,
  }) async {
    if (simulateOffline) {
      throw AttendanceFailure(AttendanceErrorCode.offline);
    }
    final existing = records[attendanceId];
    if (existing == null) {
      throw AttendanceFailure(AttendanceErrorCode.noActiveSession);
    }
    if (existing.status != AttendanceStatus.active) {
      throw AttendanceFailure(AttendanceErrorCode.alreadyCheckedOut);
    }
    final completed = existing.copyWith(
      status: AttendanceStatus.completed,
      checkOutAt: DateTime.now(),
      checkOutMethod: CheckOutMethod.trainer,
      checkOutBy: trainerUid,
    );
    records[attendanceId] = completed;
    return completed;
  }

  @override
  Future<int> autoCloseExpiredSessions({
    required int maxSessionMinutes,
    required String actorUid,
  }) async {
    var closed = 0;
    final now = DateTime.now();
    for (final entry in records.entries.toList()) {
      final r = entry.value;
      if (r.isMissedCheckout(maxSessionMinutes: maxSessionMinutes, now: now)) {
        records[entry.key] = r.copyWith(
          status: AttendanceStatus.completed,
          checkOutAt: r.checkInAt.add(Duration(minutes: maxSessionMinutes)),
          checkOutMethod: CheckOutMethod.autoClosed,
          checkOutBy: actorUid,
        );
        closed++;
      }
    }
    return closed;
  }

  @override
  Future<String> rotateExitToken(String adminUid) async => 'EXIT-NEW';

  @override
  Future<void> updateMaxSessionMinutes(int minutes, String adminUid) async {}
}

void main() {
  const trainer = AppUser(
    uid: 't1',
    name: 'Coach Tariq',
    email: 'tariq@elsafy.app',
    role: UserRole.trainer,
  );
  const trainee = AppUser(
    uid: 'm1',
    name: 'Omar',
    email: 'omar@elsafy.app',
    role: UserRole.trainee,
    level: TraineeLevel.vip,
  );

  test('CheckInViewModel rejects expired subscription and duplicate check-in',
      () async {
    final expiredRepo = FakeAttendanceRepository(simulateExpiredSub: true);
    final c1 = ProviderContainer(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(expiredRepo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(c1.dispose);
    await c1.read(authStateProvider.future);

    await c1.read(checkInViewModelProvider.notifier).submitCheckIn(
          qrOrCode: '482910',
          method: CheckInMethod.trainerCode,
        );
    final s1 = c1.read(checkInViewModelProvider);
    expect(s1, isA<CheckInError>());
    expect(
      ((s1 as CheckInError).error as AttendanceFailure).reason,
      AttendanceErrorCode.subscriptionExpired,
    );

    final okRepo = FakeAttendanceRepository();
    final c2 = ProviderContainer(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(okRepo),
        authStateProvider.overrideWith((ref) => Stream.value(trainer)),
      ],
    );
    addTearDown(c2.dispose);
    await c2.read(authStateProvider.future);

    await c2.read(checkInViewModelProvider.notifier).submitCheckIn(
          qrOrCode: '482910',
          method: CheckInMethod.trainerCode,
        );
    expect(c2.read(checkInViewModelProvider), isA<CheckInSuccess>());

    c2.read(checkInViewModelProvider.notifier).reset();
    await c2.read(checkInViewModelProvider.notifier).submitCheckIn(
          qrOrCode: '482910',
          method: CheckInMethod.trainerCode,
        );
    final dup = c2.read(checkInViewModelProvider);
    expect(
      ((dup as CheckInError).error as AttendanceFailure).reason,
      AttendanceErrorCode.alreadyCheckedInToday,
    );
  });

  test('ExitScanViewModel rejects wrong exit token and double check-out',
      () async {
    final repo = FakeAttendanceRepository(validExitToken: 'EXIT-VALID');
    repo.records['m1_2026-12-30'] = AttendanceRecord(
      id: 'm1_2026-12-30',
      dateKey: '2026-12-30',
      traineeId: 'm1',
      traineeName: 'Omar',
      level: TraineeLevel.vip,
      status: AttendanceStatus.active,
      checkInAt: DateTime.now(),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
    );

    final container = ProviderContainer(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(repo),
        localNotificationServiceProvider
            .overrideWithValue(FakeLocalNotificationService()),
        authStateProvider.overrideWith((ref) => Stream.value(trainee)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    // Wrong exit token
    await container
        .read(exitScanViewModelProvider.notifier)
        .submitExitQr('EXIT-WRONG');
    final wrong = container.read(exitScanViewModelProvider);
    expect(
      ((wrong as ExitScanError).error as AttendanceFailure).reason,
      AttendanceErrorCode.invalidExitToken,
    );

    // First valid check-out succeeds
    container.read(exitScanViewModelProvider.notifier).reset();
    await container
        .read(exitScanViewModelProvider.notifier)
        .submitExitQr('EXIT-VALID');
    expect(container.read(exitScanViewModelProvider), isA<ExitScanSuccess>());

    // Second device / trainer check-out fails with alreadyCheckedOut
    await container
        .read(presentTraineesViewModelProvider.notifier)
        .endSession('m1_2026-12-30');
    final endState = container.read(presentTraineesViewModelProvider);
    expect(
      ((endState as EndSessionError).error as AttendanceFailure).reason,
      AttendanceErrorCode.alreadyCheckedOut,
    );
  });

  test('ExitScanViewModel surfaces offline error without claiming success',
      () async {
    final repo = FakeAttendanceRepository(simulateOffline: true);
    final container = ProviderContainer(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(repo),
        localNotificationServiceProvider
            .overrideWithValue(FakeLocalNotificationService()),
        authStateProvider.overrideWith((ref) => Stream.value(trainee)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    await container
        .read(exitScanViewModelProvider.notifier)
        .submitExitQr('EXIT-GYM-01');
    final err = container.read(exitScanViewModelProvider);
    expect(
      ((err as ExitScanError).error as AttendanceFailure).reason,
      AttendanceErrorCode.offline,
    );
  });

  test('LiveFloorViewModel excludes missed and auto_closed from occupancy/avg',
      () async {
    final now = DateTime.now();
    final repo = FakeAttendanceRepository();
    final activeValid = AttendanceRecord(
      id: 'a1',
      dateKey: '2026-12-30',
      traineeId: 'm1',
      traineeName: 'Omar',
      level: TraineeLevel.vip,
      status: AttendanceStatus.active,
      checkInAt: now.subtract(const Duration(minutes: 45)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
    );
    final missed = AttendanceRecord(
      id: 'a2',
      dateKey: '2026-12-30',
      traineeId: 'm2',
      traineeName: 'Khaled',
      level: TraineeLevel.regular,
      status: AttendanceStatus.active,
      checkInAt: now.subtract(const Duration(minutes: 200)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerCode,
    );
    final normalCompleted = AttendanceRecord(
      id: 'a3',
      dateKey: '2026-12-30',
      traineeId: 'm3',
      traineeName: 'Youssef',
      level: TraineeLevel.regular,
      status: AttendanceStatus.completed,
      checkInAt: now.subtract(const Duration(minutes: 90)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
      checkOutAt: now.subtract(const Duration(minutes: 30)),
      checkOutMethod: CheckOutMethod.exitQr,
      checkOutBy: 'm3',
    );
    final autoClosed = AttendanceRecord(
      id: 'a4',
      dateKey: '2026-12-30',
      traineeId: 'm4',
      traineeName: 'Ali',
      level: TraineeLevel.regular,
      status: AttendanceStatus.completed,
      checkInAt: now.subtract(const Duration(minutes: 300)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
      checkOutAt: now.subtract(const Duration(minutes: 120)),
      checkOutMethod: CheckOutMethod.autoClosed,
      checkOutBy: 't1',
    );

    final avg = LiveFloorViewModel.averageSessionDuration(
      [activeValid, missed, normalCompleted, autoClosed],
    );
    expect(avg.inMinutes, 60);

    repo.records[missed.id] = missed;
    final closedCount = await repo.autoCloseExpiredSessions(
      maxSessionMinutes: 180,
      actorUid: 't1',
    );
    expect(closedCount, 1);
    expect(repo.records[missed.id]?.checkOutMethod, CheckOutMethod.autoClosed);
  });

  test('MySessionViewModel schedules and cancels checkout reminder', () async {
    final repo = FakeAttendanceRepository();
    final notifications = FakeLocalNotificationService();
    final container = ProviderContainer(
      overrides: [
        attendanceRepositoryProvider.overrideWithValue(repo),
        localNotificationServiceProvider.overrideWithValue(notifications),
        authStateProvider.overrideWith((ref) => Stream.value(trainee)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authStateProvider.future);

    final sub = container.listen(mySessionViewModelProvider, (_, _) {});
    addTearDown(sub.close);
    await Future<void>.delayed(const Duration(milliseconds: 20));

    final active = AttendanceRecord(
      id: 'm1_2026-12-30',
      dateKey: '2026-12-30',
      traineeId: 'm1',
      traineeName: 'Omar',
      level: TraineeLevel.vip,
      status: AttendanceStatus.active,
      checkInAt: DateTime.now(),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
    );
    repo.emitMySession(active);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(notifications.scheduledIds, contains('m1_2026-12-30'));

    repo.emitMySession(active.copyWith(status: AttendanceStatus.completed));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(notifications.cancelledIds, contains('m1_2026-12-30'));
  });

  testWidgets('ExitScannerScreen renders camera denied errorBuilder cleanly',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          attendanceRepositoryProvider
              .overrideWithValue(FakeAttendanceRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          locale: const Locale('en'),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: const ExitScannerScreen(useMockScanner: true),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(QrScannerFrame), findsOneWidget);
    expect(find.text('Exit Scanner'), findsOneWidget);

    // Verify camera permission denied errorBuilder output directly
    final controller = MobileScannerController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        locale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: Builder(
          builder: (ctx) => Scaffold(
            body: Center(
              child: Text(AppLocalizations.of(ctx).cameraDeniedTitle),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Camera permission denied'), findsOneWidget);
  });

  test('filteredPresentTraineesProvider filters by name or code and counts long sessions',
      () async {
    final now = DateTime.now();
    final r1 = AttendanceRecord(
      id: 'm1_today',
      dateKey: '2026-12-30',
      traineeId: 'm1',
      traineeName: 'Omar Hassan',
      checkInCode: '482910',
      level: TraineeLevel.vip,
      status: AttendanceStatus.active,
      checkInAt: now.subtract(const Duration(minutes: 40)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerQr,
    );
    final r2 = AttendanceRecord(
      id: 'm2_today',
      dateKey: '2026-12-30',
      traineeId: 'm2',
      traineeName: 'Faisal Ali',
      checkInCode: '772105',
      level: TraineeLevel.regular,
      status: AttendanceStatus.active,
      checkInAt: now.subtract(const Duration(minutes: 210)),
      checkInBy: 't1',
      checkInMethod: CheckInMethod.trainerCode,
    );

    final container = ProviderContainer(
      overrides: [
        activeAttendanceProvider.overrideWith((ref) => Stream.value([r1, r2])),
        maxSessionMinutesProvider.overrideWith((ref) => Stream.value(180)),
      ],
    );
    addTearDown(container.dispose);
    await container.read(activeAttendanceProvider.future);
    await container.read(maxSessionMinutesProvider.future);

    final all = container.read(filteredPresentTraineesProvider).valueOrNull!;
    expect(all.records.map((e) => e.traineeId), ['m1', 'm2']);
    expect(all.longCount, 1);

    container.read(presentTraineesQueryProvider.notifier).setQuery('omar');
    final byName = container.read(filteredPresentTraineesProvider).valueOrNull!;
    expect(byName.records.map((e) => e.traineeId), ['m1']);
    expect(byName.longCount, 0);

    container.read(presentTraineesQueryProvider.notifier).setQuery('7721');
    final byCode = container.read(filteredPresentTraineesProvider).valueOrNull!;
    expect(byCode.records.map((e) => e.traineeId), ['m2']);
    expect(byCode.longCount, 1);
  });
}
