import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../attendance/data/models/attendance_record.dart';
import '../../../attendance/views/managers/my_session_view_model.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/views/managers/auth_view_model.dart';
import '../../../subscriptions/data/models/subscription.dart';
import '../../../subscriptions/data/models/upgrade_request.dart';
import '../../../subscriptions/data/repositories/subscription_repository.dart';
import '../../../subscriptions/data/repositories/upgrade_request_repository.dart';
import '../../data/repositories/trainee_home_repository.dart';

final myAttendanceHistoryProvider =
    StreamProvider<List<AttendanceRecord>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(traineeHomeRepositoryProvider).watchMyAttendance(user.uid);
});

final myLatestSubscriptionProvider = StreamProvider<Subscription?>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(null);
  return ref
      .watch(subscriptionRepositoryProvider)
      .watchTraineeSubscriptions(user.uid)
      .map((list) => list.firstOrNull);
});

final myUpgradeRequestsProvider = StreamProvider<List<UpgradeRequest>>((ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return Stream.value(const []);
  return ref.watch(upgradeRequestRepositoryProvider).watchMyRequests(user.uid);
});

class TraineeHomeUiState {
  const TraineeHomeUiState({
    required this.user,
    required this.latestSubscription,
    required this.activeSession,
    required this.recentAttendance,
    required this.pendingUpgradeRequest,
  });

  final AppUser user;
  final Subscription? latestSubscription;
  final AttendanceRecord? activeSession;
  final List<AttendanceRecord> recentAttendance;
  final UpgradeRequest? pendingUpgradeRequest;

  bool get isVip => user.level == TraineeLevel.vip;
  bool get hasActiveSession =>
      activeSession != null && activeSession!.status == AttendanceStatus.active;

  int get daysLeft {
    final end = latestSubscription?.endDate ?? user.subscriptionEndDate;
    if (end == null) return 0;
    final diff = end.difference(DateTime.now()).inDays;
    return diff < 0 ? 0 : diff;
  }

  int get totalDays {
    if (latestSubscription != null) {
      return (latestSubscription!.durationMonths * 30).clamp(1, 365);
    }
    return 30;
  }

  bool get isExpired {
    final end = latestSubscription?.endDate ?? user.subscriptionEndDate;
    return end == null || end.isBefore(DateTime.now());
  }

  bool get isExpiringSoon => !isExpired && daysLeft <= 7;
}

class TraineeHomeViewModel extends Notifier<AsyncValue<TraineeHomeUiState>> {
  @override
  AsyncValue<TraineeHomeUiState> build() {
    final authAsync = ref.watch(authStateProvider);
    final user = authAsync.valueOrNull;
    if (authAsync.isLoading || user == null) {
      return const AsyncLoading();
    }

    final sub = ref.watch(myLatestSubscriptionProvider).valueOrNull;
    final session = ref.watch(mySessionViewModelProvider).valueOrNull;
    final history =
        ref.watch(myAttendanceHistoryProvider).valueOrNull ?? const [];
    final requests =
        ref.watch(myUpgradeRequestsProvider).valueOrNull ?? const [];
    final pending = requests
        .where((r) => r.status == UpgradeRequestStatus.pending)
        .firstOrNull;

    return AsyncData(
      TraineeHomeUiState(
        user: user,
        latestSubscription: sub,
        activeSession: session,
        recentAttendance: history,
        pendingUpgradeRequest: pending,
      ),
    );
  }
}

final traineeHomeViewModelProvider =
    NotifierProvider<TraineeHomeViewModel, AsyncValue<TraineeHomeUiState>>(
  TraineeHomeViewModel.new,
);
