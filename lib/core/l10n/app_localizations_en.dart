// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'El Safy Gym';

  @override
  String get appTagline => 'Manage. Train. Progress.';

  @override
  String get splashSubtitle => 'GYM MANAGEMENT';

  @override
  String get splashLoading => 'Loading your gym workspace...';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in with your phone number or email to continue.';

  @override
  String get loginIdentifierLabel => 'Phone or email';

  @override
  String get loginIdentifierHint => '+20 10 0000 0000 or name@elsafy.app';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordDialogTitle => 'Reset password';

  @override
  String get forgotPasswordDialogBody =>
      'Enter your email address to receive a password reset link, or ask your gym admin/trainer for assistance.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent => 'Password reset email sent.';

  @override
  String get signIn => 'Sign in';

  @override
  String get loginFooterNote =>
      'New trainee? Ask your trainer at the front desk to activate your subscription.';

  @override
  String get errorRequiredField => 'This field is required';

  @override
  String get errorInvalidCredentials => 'Invalid email or password.';

  @override
  String get errorAccountDisabled =>
      'Your account has been deactivated. Contact the gym admin.';

  @override
  String get errorNetwork =>
      'Network error. Please check your connection and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String get copy => 'Copy';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get profileAndSettings => 'Profile & settings';

  @override
  String get preferences => 'Preferences';

  @override
  String get language => 'Language';

  @override
  String get languageSubEn => 'English (LTR)';

  @override
  String get languageSubAr => 'Arabic (RTL)';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get lightMode => 'Light mode';

  @override
  String get systemMode => 'System default';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get system => 'System';

  @override
  String get account => 'Account';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm new password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get passwordUpdated => 'Password updated successfully.';

  @override
  String get appVersion => 'App version';

  @override
  String get logOut => 'Log out';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleTrainer => 'Trainer';

  @override
  String get roleTrainee => 'Trainee';

  @override
  String get levelVip => 'VIP';

  @override
  String get levelRegular => 'Regular';

  @override
  String get screenRecordingTitle => 'Screen recording detected.';

  @override
  String get screenRecordingBody => 'Stop recording to continue.';

  @override
  String get screenshotWarningTitle => 'Screenshot detected';

  @override
  String get screenshotWarningBody =>
      'For your security, do not share screenshots of QR codes, access codes, or temporary passwords.';

  @override
  String get gymSettings => 'Gym settings';

  @override
  String get maxSessionMinutes => 'Max session duration (minutes)';

  @override
  String get dashboardPlaceholderTitle => 'Admin Dashboard';

  @override
  String get trainerHomePlaceholderTitle => 'Trainer Workspace';

  @override
  String get traineeHomePlaceholderTitle => 'Trainee Home';

  @override
  String get comingInNextPhase =>
      'Full module arrives in the next build phase.';

  @override
  String get openSettings => 'Settings';

  @override
  String get navCheckIn => 'Check-in';

  @override
  String get navTrainees => 'Trainees';

  @override
  String get navPractices => 'Practices';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navMembers => 'Members';

  @override
  String get navFinance => 'Finance';

  @override
  String get navMaintenance => 'Maintenance';

  @override
  String get navMore => 'More';

  @override
  String get trainersTitle => 'Trainers';

  @override
  String activeCount(int count) {
    return '$count active';
  }

  @override
  String get onDuty => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get addTrainer => 'Add trainer';

  @override
  String get fullName => 'Full name';

  @override
  String get emailAddress => 'Email address';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get createTrainerAccount => 'Create trainer account';

  @override
  String get trainerCreated => 'Trainer account created';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get activate => 'Activate';

  @override
  String get noTrainersYet => 'No trainers yet';

  @override
  String get traineesTitle => 'Trainees';

  @override
  String get searchTraineeHint => 'Search trainee...';

  @override
  String get newButton => 'New';

  @override
  String get filterAll => 'All';

  @override
  String get filterActive => 'Active';

  @override
  String get filterExpiring => 'Expiring';

  @override
  String get filterExpired => 'Expired';

  @override
  String get newSubscriptionsSection => 'New subscriptions';

  @override
  String get allTraineesSection => 'All trainees';

  @override
  String daysLeftLabel(int days) {
    return '$days days left';
  }

  @override
  String get statusActive => 'Active';

  @override
  String get statusExpiringSoon => 'Expiring soon';

  @override
  String get statusExpired => 'Expired';

  @override
  String get noTraineesFound => 'No trainees found';

  @override
  String get newSubscriptionTitle => 'New subscription';

  @override
  String get renewSubscriptionTitle => 'Renew subscription';

  @override
  String get traineeNameLabel => 'Trainee name';

  @override
  String get levelLabel => 'Level';

  @override
  String get regularRate => 'Regular (300 EGP/mo)';

  @override
  String get vipRate => 'VIP (500 EGP/mo)';

  @override
  String get durationLabel => 'Duration';

  @override
  String monthsCount(int months) {
    return '$months months';
  }

  @override
  String get oneMonth => '1 month (30 days)';

  @override
  String get threeMonths => '3 months (90 days)';

  @override
  String get sixMonths => '6 months (180 days)';

  @override
  String get twelveMonths => '12 months (365 days)';

  @override
  String get basePrice => 'Base price';

  @override
  String get discountLabel => 'Discount';

  @override
  String get finalTotal => 'Final total';

  @override
  String get amountPaidEgp => 'Amount paid (EGP)';

  @override
  String get activateSubscription => 'Activate subscription';

  @override
  String get subscriptionActivated => 'Subscription activated';

  @override
  String get sixDigitCode => '6-digit check-in code';

  @override
  String get temporaryPassword => 'Temporary login password';

  @override
  String get screenProtectedNotice =>
      'Protected screen: screenshots are disabled';

  @override
  String get traineeDetailsTitle => 'Trainee details';

  @override
  String get membershipLevel => 'Membership level';

  @override
  String get vipPracticesHint => 'VIP includes custom trainer practices';

  @override
  String get currentSubscription => 'Current subscription';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'End date';

  @override
  String get planLabel => 'Plan';

  @override
  String get amountPaid => 'Amount paid';

  @override
  String get renewSubscription => 'Renew subscription';

  @override
  String get confirmLevelChangeTitle => 'Change membership level';

  @override
  String upgradePriceDiffBody(String amount) {
    return 'Upgrading to VIP records a price difference of $amount.';
  }

  @override
  String get downgradeWarningBody =>
      'Downgrading to Regular hides VIP practices for this trainee.';

  @override
  String get confirm => 'Confirm';

  @override
  String get subscriptionsTitle => 'Subscriptions';

  @override
  String get searchSubscriptionsHint => 'Search by trainee name...';

  @override
  String get subscriptionDetailsTitle => 'Subscription details';

  @override
  String get planAndPayment => 'Plan & payment';

  @override
  String get recordedBy => 'Recorded by';

  @override
  String get noSubscriptionsFound => 'No subscriptions found';

  @override
  String get checkInTitle => 'Check-in';

  @override
  String currentlyInGymCount(int count) {
    return 'Currently in gym ($count)';
  }

  @override
  String get alignTraineeQr => 'Align trainee QR code';

  @override
  String get scansAutomatically => 'Scans automatically on detection';

  @override
  String get toggleFlash => 'Toggle flash';

  @override
  String get enterTraineeCode => 'Enter trainee code';

  @override
  String get enterTraineeCodeHint =>
      'Use the 6-digit code if the camera cannot scan.';

  @override
  String get verifyCode => 'Verify';

  @override
  String get checkInSuccessTitle => 'Checked in';

  @override
  String get checkInRejectedTitle => 'Check-in rejected';

  @override
  String get alreadyCheckedInToday => 'Trainee already checked in today.';

  @override
  String get subscriptionExpiredError =>
      'Subscription is expired. Please renew before check-in.';

  @override
  String get traineeNotFoundError =>
      'No trainee matched this QR or 6-digit code.';

  @override
  String get backToCheckIn => 'Back to Check-in';

  @override
  String get currentlyInGymTitle => 'Currently in Gym';

  @override
  String activeCountBadge(int count) {
    return '$count Active';
  }

  @override
  String traineesInsideCount(int count) {
    return '$count trainees inside';
  }

  @override
  String longSessionsCount(int count) {
    return '$count long';
  }

  @override
  String get searchByNameOrCode => 'Search by name or code...';

  @override
  String checkedInAt(String time) {
    return 'Checked in at $time';
  }

  @override
  String get activeInGym => 'Active in Gym';

  @override
  String get missedCheckoutLabel => 'Missed check-out';

  @override
  String get endSession => 'End Session';

  @override
  String get noOneInGym => 'No trainees currently in the gym';

  @override
  String get endSessionTitle => 'End Session';

  @override
  String get confirmEndSessionTitle => 'End this training session?';

  @override
  String get confirmEndSessionBody =>
      'This marks the trainee as departed and records your trainer ID.';

  @override
  String get sessionEndedTitle => 'Session ended';

  @override
  String get alreadyCheckedOutTitle => 'Already checked out';

  @override
  String get alreadyCheckedOutBody => 'This session was already completed.';

  @override
  String get backToCurrentlyInGym => 'Back to Currently in Gym';

  @override
  String get exitScannerTitle => 'Exit Scanner';

  @override
  String get pointAtExitQr => 'Point at the QR code at the gym exit';

  @override
  String get checkoutRecordsAuto => 'Check-out records automatically';

  @override
  String get scanExitQr => 'Scan exit QR';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get invalidExitQrTitle => 'Invalid exit QR';

  @override
  String get invalidExitQrBody => 'This QR code is not valid for gym exit.';

  @override
  String get noActiveSessionTitle => 'No active session';

  @override
  String get noActiveSessionBody =>
      'You do not have an active gym session to check out from.';

  @override
  String get offlineTitle => 'No internet connection';

  @override
  String get offlineBody =>
      'Check-out could not be recorded. Please reconnect and retry.';

  @override
  String get cameraDeniedTitle => 'Camera permission denied';

  @override
  String get cameraDeniedBody =>
      'Allow camera access in settings to scan the exit QR code.';

  @override
  String get sessionCompleteTitle => 'Session complete';

  @override
  String get sessionCompleteBody =>
      'Great workout! Your check-out has been recorded.';

  @override
  String get durationLabelShort => 'Duration';

  @override
  String get checkInsToday => 'Check-ins';

  @override
  String get departedToday => 'Departed';

  @override
  String get missedToday => 'Missed';

  @override
  String activeInGymTab(int count) {
    return 'Active in Gym ($count)';
  }

  @override
  String leftTodayTab(int count) {
    return 'Left today ($count)';
  }

  @override
  String get methodExitQr => 'Exit QR';

  @override
  String get methodTrainer => 'Trainer';

  @override
  String get methodAutoClosed => 'Auto-closed';

  @override
  String get avgDurationLabel => 'Avg duration';

  @override
  String get exitQrTitle => 'Exit QR';

  @override
  String get exitGateTitle => 'El-Safy Exit Gate';

  @override
  String get exitGateSubtitle =>
      'Print and place this QR code at the gym exit door.';

  @override
  String get generateNewCode => 'Generate new code';

  @override
  String get rotateWarningTitle => 'Warning: invalidates printed QR';

  @override
  String get rotateWarningBody =>
      'Generating a new code will immediately stop the current printed exit QR from working.';

  @override
  String get keepCurrent => 'Keep current';

  @override
  String get confirmNewCode => 'Confirm new code';

  @override
  String get maxSessionLengthTitle => 'Maximum session length';

  @override
  String get maxSessionLengthDesc =>
      'Auto-close sessions and mark as Missed check-out after:';

  @override
  String get attendanceReportTitle => 'Attendance Report';

  @override
  String get noAttendanceForDate => 'No attendance records for this date';

  @override
  String get navHome => 'Home';

  @override
  String get navMyQr => 'My QR';

  @override
  String get welcomeBackComma => 'Welcome back,';

  @override
  String get expiringSoonTitle => 'Expiring soon';

  @override
  String expiringSoonBody(int days) {
    return '$days days left. Renew at reception to keep access.';
  }

  @override
  String get subscriptionExpiredTitle => 'Subscription expired';

  @override
  String get subscriptionExpiredBody =>
      'Your plan ended. Visit reception to renew.';

  @override
  String get daysLeftWord => 'days left';

  @override
  String get recentAttendanceTitle => 'Recent attendance';

  @override
  String get noAttendanceYet => 'No attendance records yet';

  @override
  String get checkedInBannerTitle => 'You are checked in';

  @override
  String get scanExitQrAction => 'Scan Exit QR';

  @override
  String get pendingUpgradeTitle => 'VIP upgrade pending';

  @override
  String pendingUpgradeBody(String code) {
    return 'Request code $code · Pay at reception for trainer confirmation.';
  }

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get myQrTitle => 'My QR';

  @override
  String get showQrToTrainer => 'Show this code to your trainer at check-in.';

  @override
  String get upgradeToVipTitle => 'Upgrade to VIP';

  @override
  String get trainSmarterWithVip => 'Train smarter with VIP';

  @override
  String get vipBenefitsSubtitle =>
      'Get personalized workouts built by your trainer, delivered straight to your app.';

  @override
  String get featuresLabel => 'Features';

  @override
  String get featureQrCheckIn => 'QR check-in';

  @override
  String get featureSubTracking => 'Subscription tracking';

  @override
  String get featureNotifications => 'Notifications';

  @override
  String get featureVipPractices => 'Personalized practices from a trainer';

  @override
  String get chooseUpgradeOption => 'Choose upgrade option';

  @override
  String get upgradeRemainingDaysOption => 'Upgrade for remaining days';

  @override
  String get renewAsVipOption => 'Renew as VIP';

  @override
  String get upgradeBreakdownTitle => 'Upgrade Breakdown';

  @override
  String get remainingRegularDays => 'Remaining regular days';

  @override
  String get totalAmountDue => 'Total amount due';

  @override
  String get payAtReceptionNote =>
      'Tap confirm to generate a payment request code. Pay at reception so a trainer can confirm and activate your VIP status.';

  @override
  String get confirmAndSendRequest => 'Confirm & send request';

  @override
  String get requestSentTitle => 'Request sent';

  @override
  String get requestSentBody =>
      'Show this request code at reception to pay and activate VIP.';

  @override
  String get requestCodeLabel => 'Request code';

  @override
  String get upgradeRequestsTitle => 'Upgrade Requests';

  @override
  String pendingRequestsTab(int count) {
    return 'Pending ($count)';
  }

  @override
  String get confirmUpgrade => 'Confirm';

  @override
  String get rejectUpgrade => 'Reject';

  @override
  String get noPendingRequests => 'No pending upgrade requests';

  @override
  String upgradeConfirmedMsg(String amount) {
    return 'VIP upgrade confirmed ($amount)';
  }

  @override
  String get practiceBuilderTitle => 'Practice builder';

  @override
  String get selectVipTrainees => 'VIP trainees';

  @override
  String get noVipTrainees => 'No active VIP trainees found';

  @override
  String get practiceTitleLabel => 'Practice title';

  @override
  String get scheduledDateLabel => 'Scheduled date';

  @override
  String exerciseNumber(int index) {
    return 'Exercise $index';
  }

  @override
  String get exerciseNameLabel => 'Exercise name';

  @override
  String get setsLabel => 'Sets';

  @override
  String get repsLabel => 'Reps';

  @override
  String get restLabel => 'Rest';

  @override
  String get coachingNotesLabel => 'Coaching notes';

  @override
  String get videoLinkLabel => 'Video link (https://)';

  @override
  String get invalidHttpsUrl => 'Must be a valid https:// link';

  @override
  String get addExercise => 'Add exercise';

  @override
  String get sendPractice => 'Send practice to trainee(s)';

  @override
  String get practiceSentMsg => 'Practice sent to VIP trainees';

  @override
  String get sentPracticesTitle => 'Sent practices';

  @override
  String get buildNewPractice => 'Build new VIP practice';

  @override
  String get noSentPractices => 'No practices sent yet';

  @override
  String get practiceDone => 'Done';

  @override
  String get practiceNotDone => 'Not done';

  @override
  String get vipPracticesTitle => 'Practices';

  @override
  String get noPracticesYet => 'No practices assigned yet';

  @override
  String exercisesCountLabel(int count) {
    return '$count exercises';
  }

  @override
  String get todayLabel => 'Today';

  @override
  String get yesterdayLabel => 'Yesterday';

  @override
  String get exercisesChecklist => 'Exercises checklist';

  @override
  String completedCounter(int done, int total) {
    return '$done / $total completed';
  }

  @override
  String get formVideo => 'Form video';

  @override
  String get markAsDone => 'Mark as done';

  @override
  String get markAsNotDone => 'Completed (tap to undo)';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String allFilterCount(int count) {
    return 'All ($count)';
  }

  @override
  String unreadFilterCount(int count) {
    return 'Unread ($count)';
  }

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noUnreadNotifications => 'All caught up! No unread notifications.';

  @override
  String get sendNotificationTitle => 'Send notification';

  @override
  String get audienceLabel => 'Audience';

  @override
  String get audienceAll => 'All';

  @override
  String get audienceTrainers => 'All trainers';

  @override
  String get audienceTrainees => 'All trainees';

  @override
  String get audienceVip => 'VIP';

  @override
  String get audienceRegular => 'Regular';

  @override
  String get audienceOnePerson => 'One person';

  @override
  String get selectRecipientLabel => 'Select person';

  @override
  String get notificationTitleLabel => 'Title';

  @override
  String get notificationBodyLabel => 'Message';

  @override
  String get livePreviewLabel => 'Live preview';

  @override
  String toPrefix(String audience) {
    return 'To: $audience';
  }

  @override
  String get noPushServerNotice =>
      'Note: Users whose app is closed will see this message as soon as they open the app.';

  @override
  String get notificationSentMsg => 'Notification sent';

  @override
  String get discountsTitle => 'Discounts';

  @override
  String get activeAndScheduled => 'Active & scheduled';

  @override
  String get noDiscountsYet => 'No discounts created yet';

  @override
  String get createDiscount => 'Create discount';

  @override
  String get discountNameLabel => 'Discount name';

  @override
  String get discountTypeLabel => 'Type';

  @override
  String get discountTypePercentage => 'Percentage (%)';

  @override
  String get discountTypeFixed => 'Fixed (EGP)';

  @override
  String get discountValueLabel => 'Value';

  @override
  String get startDateLabel => 'Start date';

  @override
  String get endDateLabel => 'End date';

  @override
  String get appliesToLabel => 'Applies to';

  @override
  String get appliesToBoth => 'Both';

  @override
  String get saveDiscount => 'Save discount';

  @override
  String get discountSavedMsg => 'Discount saved';

  @override
  String get selectDiscountLabel => 'Discount';

  @override
  String get noDiscountOption => 'No discount';

  @override
  String get adminSubtitle => 'El Safy Gym Admin';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get overviewPeriod => 'Overview period';

  @override
  String get netProfitLabel => 'Net profit';

  @override
  String get revenueLabel => 'Revenue';

  @override
  String get expensesLabel => 'Expenses';

  @override
  String get activeSubsLabel => 'Active subs';

  @override
  String get expiring7dLabel => 'Expiring (7d)';

  @override
  String get traineesLabel => 'Trainees';

  @override
  String get trainersLabel => 'Trainers';

  @override
  String get liveFloorTitle => 'Active in Gym';

  @override
  String insideCount(int count) {
    return '$count inside';
  }

  @override
  String get todayAttendanceLabel => 'Today attendance';

  @override
  String get utilitiesUsageTitle => 'Utilities usage';

  @override
  String get electricityLabel => 'Electricity';

  @override
  String get waterLabel => 'Water';

  @override
  String get noFinancialDataMonth =>
      'No revenue or expenses recorded for this month';

  @override
  String get expenseBreakdownTitle => 'Expenses breakdown';

  @override
  String get expensesTitle => 'Expenses';

  @override
  String get addExpenseTitle => 'Add expense';

  @override
  String get editExpenseTitle => 'Edit expense';

  @override
  String get categoryLabel => 'Category';

  @override
  String get catElectricity => 'Electricity';

  @override
  String get catWater => 'Water';

  @override
  String get catMaintenance => 'Maintenance';

  @override
  String get catSalaries => 'Salaries';

  @override
  String get catRent => 'Rent';

  @override
  String get catOther => 'Other';

  @override
  String get amountEgpLabel => 'Amount (EGP)';

  @override
  String get dateLabel => 'Date';

  @override
  String get noteLabel => 'Note';

  @override
  String get kwhReadingLabel => 'Meter reading (kWh)';

  @override
  String get m3ReadingLabel => 'Meter reading (m³)';

  @override
  String get saveExpense => 'Save expense';

  @override
  String get expenseSavedMsg => 'Expense saved';

  @override
  String get noExpensesForMonth => 'No expenses recorded for this month';

  @override
  String get noUtilityDataForMonth =>
      'No utility expenses recorded for this period';

  @override
  String get vsPreviousPeriod => 'vs previous period';

  @override
  String get notRecorded => 'Not recorded';

  @override
  String get maintenanceTitle => 'Maintenance';

  @override
  String get equipmentStatusTitle => 'Equipment status';

  @override
  String get addEquipmentTitle => 'Add equipment';

  @override
  String get equipmentNameLabel => 'Equipment name';

  @override
  String get equipmentBrandLabel => 'Brand';

  @override
  String get statusWorking => 'Working';

  @override
  String get statusNeedsService => 'Needs service';

  @override
  String get statusOutOfOrder => 'Out of order';

  @override
  String get nextServiceLabel => 'Next service';

  @override
  String get serviceHistoryTitle => 'Service history';

  @override
  String get noServiceHistory => 'No service history yet';

  @override
  String get logMaintenanceTitle => 'Log maintenance';

  @override
  String get equipmentLabel => 'Equipment';

  @override
  String get costEgpLabel => 'Cost (EGP)';

  @override
  String get workPerformedLabel => 'Work performed';

  @override
  String get saveMaintenanceLog => 'Save maintenance log';

  @override
  String get maintenanceSavedMsg => 'Maintenance logged';

  @override
  String get requestAccountDeletion => 'Request account deletion';

  @override
  String get deletionRequestPending => 'Deletion request pending';

  @override
  String get deletionRequestConfirmBody =>
      'Submit a request to permanently delete your El-Safy account and personal data. An admin will process it manually.';

  @override
  String get deletionReasonLabel => 'Reason (optional)';

  @override
  String get deletionRequestSubmittedMsg =>
      'Account deletion request submitted';

  @override
  String get deletionRequestsTitle => 'Account deletion requests';

  @override
  String get noDeletionRequests => 'No pending account deletion requests';

  @override
  String get markDeletionCompleted => 'Mark completed';
}
