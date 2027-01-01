import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/attendance/data/models/attendance_record.dart';
import '../../features/attendance/views/admin_attendance_report_screen.dart';
import '../../features/attendance/views/admin_exit_qr_screen.dart';
import '../../features/attendance/views/admin_live_floor_screen.dart';
import '../../features/attendance/views/checkin_result_screen.dart';
import '../../features/attendance/views/exit_scanner_screen.dart';
import '../../features/attendance/views/session_complete_screen.dart';
import '../../features/attendance/views/trainer_checkin_screen.dart';
import '../../features/attendance/views/trainer_currently_in_gym_screen.dart';
import '../../features/attendance/views/trainer_end_session_screen.dart';
import '../../features/attendance/views/managers/check_in_view_model.dart';
import '../../features/auth/data/models/app_user.dart';
import '../../features/auth/data/models/user_role.dart';
import '../../features/auth/views/login_screen.dart';
import '../../features/auth/views/profile_settings_screen.dart';
import '../../features/auth/views/splash_screen.dart';
import '../../features/auth/views/managers/auth_view_model.dart';
import '../../features/dashboard/views/admin_dashboard_screen.dart';
import '../../features/dashboard/views/admin_more_screen.dart';
import '../../features/discounts/views/discounts_screen.dart';
import '../../features/expenses/views/expenses_screen.dart';
import '../../features/maintenance/views/maintenance_screen.dart';
import '../../features/notifications/views/notifications_list_screen.dart';
import '../../features/notifications/views/send_notification_screen.dart';
import '../../features/practices/data/models/practice_plan.dart';
import '../../features/practices/views/practice_builder_screen.dart';
import '../../features/practices/views/practice_details_screen.dart';
import '../../features/practices/views/sent_practices_history_screen.dart';
import '../../features/practices/views/vip_practices_list_screen.dart';
import '../../features/subscriptions/data/models/subscription_creation_result.dart';
import '../../features/subscriptions/data/models/upgrade_request.dart';
import '../../features/subscriptions/views/new_subscription_screen.dart';
import '../../features/subscriptions/views/request_sent_screen.dart';
import '../../features/subscriptions/views/subscription_details_screen.dart';
import '../../features/subscriptions/views/subscription_success_screen.dart';
import '../../features/subscriptions/views/subscriptions_list_screen.dart';
import '../../features/subscriptions/views/trainee_details_screen.dart';
import '../../features/subscriptions/views/trainees_list_screen.dart';
import '../../features/subscriptions/views/trainer_upgrade_requests_screen.dart';
import '../../features/subscriptions/views/upgrade_summary_screen.dart';
import '../../features/subscriptions/views/vip_benefits_screen.dart';
import '../../features/trainee_home/views/trainee_home_screen.dart';
import '../../features/trainee_home/views/trainee_qr_screen.dart';
import '../../features/trainers/views/trainers_management_screen.dart';
import 'route_names.dart';

/// Pure helper for role-based route resolution and guard checks (unit-testable).
String? resolveAuthRedirect({
  required AsyncValue<AppUser?> authState,
  required String location,
}) {
  if (authState.isLoading) {
    return location == RouteNames.splash ? null : RouteNames.splash;
  }

  final user = authState.valueOrNull;
  if (user == null || !user.active) {
    return location == RouteNames.login ? null : RouteNames.login;
  }

  final defaultHome = homeRouteForRole(user.role);

  if (location == RouteNames.splash || location == RouteNames.login) {
    return defaultHome;
  }

  if (location == RouteNames.settings || location == RouteNames.notifications) {
    return null;
  }

  if (location.startsWith('/admin') && user.role != UserRole.admin) {
    return defaultHome;
  }
  if (location.startsWith('/trainer') && user.role != UserRole.trainer) {
    return defaultHome;
  }
  if (location.startsWith('/trainee') && user.role != UserRole.trainee) {
    return defaultHome;
  }
  if (location.startsWith('/trainee/practices') &&
      user.level != TraineeLevel.vip) {
    return RouteNames.traineeHome;
  }

  return null;
}

String homeRouteForRole(UserRole role) {
  return switch (role) {
    UserRole.admin => RouteNames.adminDashboard,
    UserRole.trainer => RouteNames.trainerCheckIn,
    UserRole.trainee => RouteNames.traineeHome,
  };
}

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: RouteNames.splash,
    redirect: (BuildContext context, GoRouterState state) {
      return resolveAuthRedirect(
        authState: authState,
        location: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.settings,
        builder: (context, state) => const ProfileSettingsScreen(),
      ),
      GoRoute(
        path: RouteNames.notifications,
        builder: (context, state) => const NotificationsListScreen(),
      ),
      GoRoute(
        path: RouteNames.adminSendNotification,
        builder: (context, state) => const SendNotificationScreen(),
      ),
      GoRoute(
        path: RouteNames.adminDiscounts,
        builder: (context, state) => const DiscountsScreen(),
      ),
      GoRoute(
        path: RouteNames.adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: RouteNames.adminExpenses,
        builder: (context, state) => const ExpensesScreen(),
      ),
      GoRoute(
        path: RouteNames.adminMaintenance,
        builder: (context, state) => const MaintenanceScreen(),
      ),
      GoRoute(
        path: RouteNames.adminMore,
        builder: (context, state) => const AdminMoreScreen(),
      ),
      GoRoute(
        path: RouteNames.adminTrainers,
        builder: (context, state) => const TrainersManagementScreen(),
      ),
      GoRoute(
        path: RouteNames.adminSubscriptions,
        builder: (context, state) => const SubscriptionsListScreen(),
      ),
      GoRoute(
        path: '${RouteNames.adminSubscriptions}/:id',
        builder: (context, state) => SubscriptionDetailsScreen(
          subscriptionId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: RouteNames.adminLiveFloor,
        builder: (context, state) => const AdminLiveFloorScreen(),
      ),
      GoRoute(
        path: RouteNames.adminExitQr,
        builder: (context, state) => const AdminExitQrScreen(),
      ),
      GoRoute(
        path: RouteNames.adminAttendance,
        builder: (context, state) => const AdminAttendanceReportScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerHome,
        redirect: (context, state) => RouteNames.trainerCheckIn,
      ),
      GoRoute(
        path: RouteNames.trainerCheckIn,
        builder: (context, state) => const TrainerCheckInScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerCheckInResult,
        builder: (context, state) => CheckInResultScreen(
          result: state.extra! as CheckInActionState,
        ),
      ),
      GoRoute(
        path: RouteNames.trainerCurrentlyInGym,
        builder: (context, state) => const TrainerCurrentlyInGymScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerEndSession,
        builder: (context, state) => TrainerEndSessionScreen(
          record: state.extra! as AttendanceRecord,
        ),
      ),
      GoRoute(
        path: RouteNames.trainerTrainees,
        builder: (context, state) => const TraineesListScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerUpgradeRequests,
        builder: (context, state) => const TrainerUpgradeRequestsScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerPracticesHistory,
        builder: (context, state) => const SentPracticesHistoryScreen(),
      ),
      GoRoute(
        path: RouteNames.trainerPracticeBuilder,
        builder: (context, state) => const PracticeBuilderScreen(),
      ),
      GoRoute(
        path: '${RouteNames.trainerTrainees}/:id',
        builder: (context, state) => TraineeDetailsScreen(
          traineeId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: RouteNames.newSubscription,
        builder: (context, state) => NewSubscriptionScreen(
          existingTrainee: state.extra as AppUser?,
        ),
      ),
      GoRoute(
        path: RouteNames.subscriptionSuccess,
        builder: (context, state) => SubscriptionSuccessScreen(
          result: state.extra! as SubscriptionCreationResult,
        ),
      ),
      GoRoute(
        path: RouteNames.traineeHome,
        builder: (context, state) => const TraineeHomeScreen(),
      ),
      GoRoute(
        path: RouteNames.traineeQr,
        builder: (context, state) => const TraineeQrScreen(),
      ),
      GoRoute(
        path: RouteNames.traineePractices,
        builder: (context, state) => const VipPracticesListScreen(),
      ),
      GoRoute(
        path: '${RouteNames.traineePractices}/:id',
        builder: (context, state) => PracticeDetailsScreen(
          practiceId: state.pathParameters['id']!,
          initialPlan: state.extra as PracticePlan?,
        ),
      ),
      GoRoute(
        path: RouteNames.traineeVipBenefits,
        builder: (context, state) => const VipBenefitsScreen(),
      ),
      GoRoute(
        path: RouteNames.traineeUpgradeSummary,
        builder: (context, state) => const UpgradeSummaryScreen(),
      ),
      GoRoute(
        path: RouteNames.traineeRequestSent,
        builder: (context, state) => RequestSentScreen(
          request: state.extra! as UpgradeRequest,
        ),
      ),
      GoRoute(
        path: RouteNames.traineeExitScan,
        builder: (context, state) => const ExitScannerScreen(),
      ),
      GoRoute(
        path: RouteNames.sessionComplete,
        builder: (context, state) => SessionCompleteScreen(
          record: state.extra! as AttendanceRecord,
        ),
      ),
    ],
  );
});
