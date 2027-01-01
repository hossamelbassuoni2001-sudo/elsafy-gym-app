/// Route path constants for `go_router`.
abstract final class RouteNames {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String settings = '/settings';
  static const String notifications = '/notifications';

  // Admin
  static const String adminDashboard = '/admin/dashboard';
  static const String adminTrainers = '/admin/trainers';
  static const String adminSubscriptions = '/admin/subscriptions';
  static const String adminLiveFloor = '/admin/live-floor';
  static const String adminExitQr = '/admin/exit-qr';
  static const String adminAttendance = '/admin/attendance';
  static const String adminSendNotification = '/admin/notifications/send';
  static const String adminDiscounts = '/admin/discounts';
  static const String adminExpenses = '/admin/expenses';
  static const String adminMaintenance = '/admin/maintenance';
  static const String adminMore = '/admin/more';

  // Trainer
  static const String trainerHome = '/trainer/home';
  static const String trainerCheckIn = '/trainer/checkin';
  static const String trainerCheckInResult = '/trainer/checkin/result';
  static const String trainerCurrentlyInGym = '/trainer/live-floor';
  static const String trainerEndSession = '/trainer/end-session';
  static const String trainerTrainees = '/trainer/trainees';
  static const String trainerUpgradeRequests = '/trainer/upgrade-requests';
  static const String trainerPracticesHistory = '/trainer/practices/history';
  static const String trainerPracticeBuilder = '/trainer/practices/new';
  static const String newSubscription = '/trainer/subscriptions/new';
  static const String subscriptionSuccess = '/trainer/subscriptions/success';

  // Trainee
  static const String traineeHome = '/trainee/home';
  static const String traineeQr = '/trainee/qr';
  static const String traineePractices = '/trainee/practices';
  static const String traineePracticesPlaceholder = '/trainee/practices';
  static const String traineeVipBenefits = '/trainee/upgrade/benefits';
  static const String traineeUpgradeSummary = '/trainee/upgrade/summary';
  static const String traineeRequestSent = '/trainee/upgrade/sent';
  static const String traineeExitScan = '/trainee/exit-scan';
  static const String sessionComplete = '/trainee/session-complete';
}
