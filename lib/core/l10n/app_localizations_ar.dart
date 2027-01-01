// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الصافى';

  @override
  String get appTagline => 'أدر. تدرّب. تقدّم.';

  @override
  String get splashSubtitle => 'إدارة الصالة الرياضية';

  @override
  String get splashLoading => 'جاري تحميل مساحة العمل...';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get loginTitle => 'مرحباً بعودتك';

  @override
  String get loginSubtitle =>
      'سجل الدخول برقم الهاتف أو البريد الإلكتروني للمتابعة.';

  @override
  String get loginIdentifierLabel => 'رقم الهاتف أو البريد الإلكتروني';

  @override
  String get loginIdentifierHint => '+20 10 0000 0000 أو name@elsafy.app';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginPasswordHint => 'أدخل كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordDialogTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get forgotPasswordDialogBody =>
      'أدخل بريدك الإلكتروني لاستلام رابط إعادة تعيين كلمة المرور، أو اطلب المساعدة من الإدارة أو المدرب.';

  @override
  String get sendResetLink => 'إرسال الرابط';

  @override
  String get resetLinkSent => 'تم إرسال رابط إعادة تعيين كلمة المرور.';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get loginFooterNote => 'متدرب جديد؟ اطلب من المدرب تفعيل اشتراكك.';

  @override
  String get errorRequiredField => 'هذا الحقل مطلوب';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorAccountDisabled => 'تم إيقاف حسابك. تواصل مع إدارة الصالة.';

  @override
  String get errorNetwork => 'خطأ في الشبكة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get errorGeneric => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get close => 'إغلاق';

  @override
  String get done => 'تم';

  @override
  String get copy => 'نسخ';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get profileAndSettings => 'الملف الشخصي والإعدادات';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get language => 'اللغة';

  @override
  String get languageSubEn => 'الإنجليزية (من اليسار لليمين)';

  @override
  String get languageSubAr => 'العربية (من اليمين لليسار)';

  @override
  String get theme => 'المظهر';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get systemMode => 'تلقائي (النظام)';

  @override
  String get dark => 'داكن';

  @override
  String get light => 'فاتح';

  @override
  String get system => 'النظام';

  @override
  String get account => 'الحساب';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get passwordMismatch => 'كلمات المرور غير متطابقة';

  @override
  String get passwordTooShort => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور بنجاح.';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get roleAdmin => 'مدير';

  @override
  String get roleTrainer => 'مدرب';

  @override
  String get roleTrainee => 'متدرب';

  @override
  String get levelVip => 'VIP';

  @override
  String get levelRegular => 'عادي';

  @override
  String get screenRecordingTitle => 'تم اكتشاف تسجيل الشاشة.';

  @override
  String get screenRecordingBody => 'أوقف التسجيل للمتابعة.';

  @override
  String get screenshotWarningTitle => 'تم التقاط لقطة شاشة';

  @override
  String get screenshotWarningBody =>
      'لحماية حسابك، لا تشارك لقطات الشاشة التي تحتوي على رموز QR أو رموز الدخول أو كلمات المرور المؤقتة.';

  @override
  String get gymSettings => 'إعدادات الصالة';

  @override
  String get maxSessionMinutes => 'أقصى مدة للجلسة (بالدقائق)';

  @override
  String get dashboardPlaceholderTitle => 'لوحة تحكم الإدارة';

  @override
  String get trainerHomePlaceholderTitle => 'مساحة المدرب';

  @override
  String get traineeHomePlaceholderTitle => 'الرئيسية للمتدرب';

  @override
  String get comingInNextPhase => 'سيتم تفعيل هذه الوحدة في المرحلة القادمة.';

  @override
  String get openSettings => 'الإعدادات';

  @override
  String get navCheckIn => 'تسجيل الدخول';

  @override
  String get navTrainees => 'المتدربون';

  @override
  String get navPractices => 'التمارين';

  @override
  String get navNotifications => 'الإشعارات';

  @override
  String get navDashboard => 'الرئيسية';

  @override
  String get navMembers => 'الأعضاء';

  @override
  String get navFinance => 'المالية';

  @override
  String get navMaintenance => 'الصيانة';

  @override
  String get navMore => 'المزيد';

  @override
  String get trainersTitle => 'المدربون';

  @override
  String activeCount(int count) {
    return '$count نشط';
  }

  @override
  String get onDuty => 'نشط';

  @override
  String get inactive => 'غير نشط';

  @override
  String get addTrainer => 'إضافة مدرب';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get createTrainerAccount => 'إنشاء حساب مدرب';

  @override
  String get trainerCreated => 'تم إنشاء حساب المدرب';

  @override
  String get deactivate => 'إيقاف';

  @override
  String get activate => 'تفعيل';

  @override
  String get noTrainersYet => 'لا يوجد مدربون بعد';

  @override
  String get traineesTitle => 'المتدربون';

  @override
  String get searchTraineeHint => 'ابحث عن متدرب...';

  @override
  String get newButton => 'جديد';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterActive => 'نشط';

  @override
  String get filterExpiring => 'قارب على الانتهاء';

  @override
  String get filterExpired => 'منتهي';

  @override
  String get newSubscriptionsSection => 'اشتراكات جديدة';

  @override
  String get allTraineesSection => 'جميع المتدربين';

  @override
  String daysLeftLabel(int days) {
    return 'متبقي $days يوم';
  }

  @override
  String get statusActive => 'نشط';

  @override
  String get statusExpiringSoon => 'ينتهي قريباً';

  @override
  String get statusExpired => 'منتهي';

  @override
  String get noTraineesFound => 'لا يوجد متدربون';

  @override
  String get newSubscriptionTitle => 'اشتراك جديد';

  @override
  String get renewSubscriptionTitle => 'تجديد الاشتراك';

  @override
  String get traineeNameLabel => 'اسم المتدرب';

  @override
  String get levelLabel => 'المستوى';

  @override
  String get regularRate => 'عادي (300 ج.م/شهر)';

  @override
  String get vipRate => 'VIP (500 ج.م/شهر)';

  @override
  String get durationLabel => 'المدة';

  @override
  String monthsCount(int months) {
    return '$months أشهر';
  }

  @override
  String get oneMonth => 'شهر واحد (30 يوم)';

  @override
  String get threeMonths => '3 أشهر (90 يوم)';

  @override
  String get sixMonths => '6 أشهر (180 يوم)';

  @override
  String get twelveMonths => '12 شهر (365 يوم)';

  @override
  String get basePrice => 'السعر الأساسي';

  @override
  String get discountLabel => 'الخصم';

  @override
  String get finalTotal => 'الإجمالي النهائي';

  @override
  String get amountPaidEgp => 'المبلغ المدفوع (ج.م)';

  @override
  String get activateSubscription => 'تفعيل الاشتراك';

  @override
  String get subscriptionActivated => 'تم تفعيل الاشتراك';

  @override
  String get sixDigitCode => 'رمز الدخول (6 أرقام)';

  @override
  String get temporaryPassword => 'كلمة المرور المؤقتة';

  @override
  String get screenProtectedNotice => 'شاشة محمية: لقطات الشاشة معطلة';

  @override
  String get traineeDetailsTitle => 'تفاصيل المتدرب';

  @override
  String get membershipLevel => 'مستوى العضوية';

  @override
  String get vipPracticesHint => 'VIP يشمل خطط تمارين مخصصة من المدرب';

  @override
  String get currentSubscription => 'الاشتراك الحالي';

  @override
  String get startDate => 'تاريخ البدء';

  @override
  String get endDate => 'تاريخ الانتهاء';

  @override
  String get planLabel => 'الخطة';

  @override
  String get amountPaid => 'المبلغ المدفوع';

  @override
  String get renewSubscription => 'تجديد الاشتراك';

  @override
  String get confirmLevelChangeTitle => 'تغيير مستوى العضوية';

  @override
  String upgradePriceDiffBody(String amount) {
    return 'الترقية إلى VIP تسجل فرق سعر قدره $amount.';
  }

  @override
  String get downgradeWarningBody =>
      'التخفيض إلى عادي يخفي تمارين VIP عن هذا المتدرب.';

  @override
  String get confirm => 'تأكيد';

  @override
  String get subscriptionsTitle => 'الاشتراكات';

  @override
  String get searchSubscriptionsHint => 'ابحث باسم المتدرب...';

  @override
  String get subscriptionDetailsTitle => 'تفاصيل الاشتراك';

  @override
  String get planAndPayment => 'الخطة والدفع';

  @override
  String get recordedBy => 'سجله';

  @override
  String get noSubscriptionsFound => 'لا توجد اشتراكات';

  @override
  String get checkInTitle => 'تسجيل الدخول';

  @override
  String currentlyInGymCount(int count) {
    return 'المتواجدون حالياً ($count)';
  }

  @override
  String get alignTraineeQr => 'وجّه الكاميرا نحو رمز QR للمتدرب';

  @override
  String get scansAutomatically => 'يتم المسح تلقائياً عند الاكتشاف';

  @override
  String get toggleFlash => 'تشغيل الفلاش';

  @override
  String get enterTraineeCode => 'أدخل رمز المتدرب';

  @override
  String get enterTraineeCodeHint =>
      'استخدم الرمز المكون من 6 أرقام إذا تعذر المسح.';

  @override
  String get verifyCode => 'تحقق';

  @override
  String get checkInSuccessTitle => 'تم تسجيل الدخول';

  @override
  String get checkInRejectedTitle => 'تم رفض تسجيل الدخول';

  @override
  String get alreadyCheckedInToday => 'تم تسجيل دخول المتدرب اليوم بالفعل.';

  @override
  String get subscriptionExpiredError =>
      'الاشتراك منتهي. يرجى التجديد قبل تسجيل الدخول.';

  @override
  String get traineeNotFoundError => 'لم يتم العثور على متدرب بهذا الرمز.';

  @override
  String get backToCheckIn => 'العودة لتسجيل الدخول';

  @override
  String get currentlyInGymTitle => 'المتواجدون في الصالة';

  @override
  String activeCountBadge(int count) {
    return '$count نشط';
  }

  @override
  String traineesInsideCount(int count) {
    return '$count متدرب بالداخل';
  }

  @override
  String longSessionsCount(int count) {
    return '$count طويلة';
  }

  @override
  String get searchByNameOrCode => 'ابحث بالاسم أو الرمز...';

  @override
  String checkedInAt(String time) {
    return 'دخل الساعة $time';
  }

  @override
  String get activeInGym => 'نشط في الصالة';

  @override
  String get missedCheckoutLabel => 'لم يسجل خروج';

  @override
  String get endSession => 'إنهاء الجلسة';

  @override
  String get noOneInGym => 'لا يوجد متدربون في الصالة حالياً';

  @override
  String get endSessionTitle => 'إنهاء الجلسة';

  @override
  String get confirmEndSessionTitle => 'هل تريد إنهاء جلسة التدريب؟';

  @override
  String get confirmEndSessionBody =>
      'سيتم تسجيل مغادرة المتدرب وحفظ معرف المدرب.';

  @override
  String get sessionEndedTitle => 'تم إنهاء الجلسة';

  @override
  String get alreadyCheckedOutTitle => 'تم تسجيل الخروج مسبقاً';

  @override
  String get alreadyCheckedOutBody => 'هذه الجلسة مكتملة بالفعل.';

  @override
  String get backToCurrentlyInGym => 'العودة للمتواجدين';

  @override
  String get exitScannerTitle => 'ماسح الخروج';

  @override
  String get pointAtExitQr => 'وجّه الكاميرا نحو رمز الخروج عند البوابة';

  @override
  String get checkoutRecordsAuto => 'يتم تسجيل الخروج تلقائياً';

  @override
  String get scanExitQr => 'مسح رمز الخروج';

  @override
  String get backToHome => 'العودة للرئيسية';

  @override
  String get invalidExitQrTitle => 'رمز خروج غير صالح';

  @override
  String get invalidExitQrBody => 'هذا الرمز غير صالح لتسجيل الخروج من الصالة.';

  @override
  String get noActiveSessionTitle => 'لا توجد جلسة نشطة';

  @override
  String get noActiveSessionBody =>
      'ليس لديك جلسة نشطة حالياً لتسجيل الخروج منها.';

  @override
  String get offlineTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get offlineBody => 'تعذر تسجيل الخروج. تحقق من الاتصال وأعد المحاولة.';

  @override
  String get cameraDeniedTitle => 'تم رفض إذن الكاميرا';

  @override
  String get cameraDeniedBody =>
      'اسمح بالوصول إلى الكاميرا من الإعدادات لمسح رمز الخروج.';

  @override
  String get sessionCompleteTitle => 'اكتملت الجلسة';

  @override
  String get sessionCompleteBody => 'تمرين رائع! تم تسجيل خروجك بنجاح.';

  @override
  String get durationLabelShort => 'المدة';

  @override
  String get checkInsToday => 'الحضور';

  @override
  String get departedToday => 'المغادرون';

  @override
  String get missedToday => 'فائتة';

  @override
  String activeInGymTab(int count) {
    return 'في الصالة ($count)';
  }

  @override
  String leftTodayTab(int count) {
    return 'غادروا اليوم ($count)';
  }

  @override
  String get methodExitQr => 'رمز الخروج';

  @override
  String get methodTrainer => 'المدرب';

  @override
  String get methodAutoClosed => 'إغلاق تلقائي';

  @override
  String get avgDurationLabel => 'متوسط المدة';

  @override
  String get exitQrTitle => 'رمز QR للخروج';

  @override
  String get exitGateTitle => 'بوابة خروج الصافى';

  @override
  String get exitGateSubtitle => 'اطبع هذا الرمز وضعه عند باب الخروج.';

  @override
  String get generateNewCode => 'إنشاء رمز جديد';

  @override
  String get rotateWarningTitle => 'تحذير: يبطل الرمز المطبوع';

  @override
  String get rotateWarningBody =>
      'إنشاء رمز جديد سيوقف عمل رمز الخروج المطبوع حالياً فوراً.';

  @override
  String get keepCurrent => 'الإبقاء على الحالي';

  @override
  String get confirmNewCode => 'تأكيد الرمز الجديد';

  @override
  String get maxSessionLengthTitle => 'الحد الأقصى لمدة الجلسة';

  @override
  String get maxSessionLengthDesc =>
      'إغلاق الجلسات تلقائياً واعتبارها فائتة بعد:';

  @override
  String get attendanceReportTitle => 'تقرير الحضور';

  @override
  String get noAttendanceForDate => 'لا توجد سجلات حضور لهذا التاريخ';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navMyQr => 'رمزي';

  @override
  String get welcomeBackComma => 'مرحباً بعودتك،';

  @override
  String get expiringSoonTitle => 'ينتهي قريباً';

  @override
  String expiringSoonBody(int days) {
    return 'متبقي $days يوم. جدد في الاستقبال للحفاظ على اشتراكك.';
  }

  @override
  String get subscriptionExpiredTitle => 'انتهى الاشتراك';

  @override
  String get subscriptionExpiredBody =>
      'انتهت خطتك. تفضل بزيارة الاستقبال للتجديد.';

  @override
  String get daysLeftWord => 'يوم متبقي';

  @override
  String get recentAttendanceTitle => 'الحضور الأخير';

  @override
  String get noAttendanceYet => 'لا توجد سجلات حضور بعد';

  @override
  String get checkedInBannerTitle => 'أنت داخل الصالة حالياً';

  @override
  String get scanExitQrAction => 'مسح رمز الخروج';

  @override
  String get pendingUpgradeTitle => 'طلب الترقية إلى VIP قيد الانتظار';

  @override
  String pendingUpgradeBody(String code) {
    return 'رمز الطلب $code · ادفع في الاستقبال ليؤكد المدرب.';
  }

  @override
  String get cancelRequest => 'إلغاء الطلب';

  @override
  String get myQrTitle => 'رمز QR الخاص بي';

  @override
  String get showQrToTrainer => 'أظهر هذا الرمز للمدرب عند تسجيل الدخول.';

  @override
  String get upgradeToVipTitle => 'الترقية إلى VIP';

  @override
  String get trainSmarterWithVip => 'تدرّب بذكاء مع VIP';

  @override
  String get vipBenefitsSubtitle =>
      'احصل على خطط تمارين مخصصة من مدربك مباشرة في التطبيق.';

  @override
  String get featuresLabel => 'المميزات';

  @override
  String get featureQrCheckIn => 'تسجيل الدخول بالـ QR';

  @override
  String get featureSubTracking => 'متابعة الاشتراك';

  @override
  String get featureNotifications => 'الإشعارات';

  @override
  String get featureVipPractices => 'تمارين مخصصة من المدرب';

  @override
  String get chooseUpgradeOption => 'اختر طريقة الترقية';

  @override
  String get upgradeRemainingDaysOption => 'ترقية للأيام المتبقية';

  @override
  String get renewAsVipOption => 'تجديد كـ VIP';

  @override
  String get upgradeBreakdownTitle => 'تفاصيل الترقية';

  @override
  String get remainingRegularDays => 'الأيام العادية المتبقية';

  @override
  String get totalAmountDue => 'المبلغ الإجمالي المستحق';

  @override
  String get payAtReceptionNote =>
      'اضغط تأكيد لإنشاء رمز طلب الدفع. ادفع في الاستقبال ليقوم المدرب بتأكيد وتفعيل VIP.';

  @override
  String get confirmAndSendRequest => 'تأكيد وإرسال الطلب';

  @override
  String get requestSentTitle => 'تم إرسال الطلب';

  @override
  String get requestSentBody => 'أظهر رمز الطلب في الاستقبال للدفع وتفعيل VIP.';

  @override
  String get requestCodeLabel => 'رمز الطلب';

  @override
  String get upgradeRequestsTitle => 'طلبات الترقية';

  @override
  String pendingRequestsTab(int count) {
    return 'المعلقة ($count)';
  }

  @override
  String get confirmUpgrade => 'تأكيد';

  @override
  String get rejectUpgrade => 'رفض';

  @override
  String get noPendingRequests => 'لا توجد طلبات ترقية معلقة';

  @override
  String upgradeConfirmedMsg(String amount) {
    return 'تم تأكيد الترقية إلى VIP ($amount)';
  }

  @override
  String get practiceBuilderTitle => 'منشئ التمارين';

  @override
  String get selectVipTrainees => 'متدربو VIP';

  @override
  String get noVipTrainees => 'لا يوجد متدربو VIP نشطون';

  @override
  String get practiceTitleLabel => 'عنوان التمرين';

  @override
  String get scheduledDateLabel => 'التاريخ المحدد';

  @override
  String exerciseNumber(int index) {
    return 'تمرين $index';
  }

  @override
  String get exerciseNameLabel => 'اسم التمرين';

  @override
  String get setsLabel => 'المجموعات';

  @override
  String get repsLabel => 'التكرارات';

  @override
  String get restLabel => 'الراحة';

  @override
  String get coachingNotesLabel => 'ملاحظات المدرب';

  @override
  String get videoLinkLabel => 'رابط الفيديو (https://)';

  @override
  String get invalidHttpsUrl => 'يجب أن يكون رابط https:// صالح';

  @override
  String get addExercise => 'إضافة تمرين';

  @override
  String get sendPractice => 'إرسال التمرين للمتدربين';

  @override
  String get practiceSentMsg => 'تم إرسال التمرين لمتدربي VIP';

  @override
  String get sentPracticesTitle => 'التمارين المرسلة';

  @override
  String get buildNewPractice => 'إنشاء تمرين VIP جديد';

  @override
  String get noSentPractices => 'لم يتم إرسال تمارين بعد';

  @override
  String get practiceDone => 'مكتمل';

  @override
  String get practiceNotDone => 'غير مكتمل';

  @override
  String get vipPracticesTitle => 'التمارين';

  @override
  String get noPracticesYet => 'لا توجد تمارين مرسلة بعد';

  @override
  String exercisesCountLabel(int count) {
    return '$count تمارين';
  }

  @override
  String get todayLabel => 'اليوم';

  @override
  String get yesterdayLabel => 'أمس';

  @override
  String get exercisesChecklist => 'قائمة التمارين';

  @override
  String completedCounter(int done, int total) {
    return '$done / $total مكتمل';
  }

  @override
  String get formVideo => 'فيديو الأداء';

  @override
  String get markAsDone => 'تحديد كمكتمل';

  @override
  String get markAsNotDone => 'مكتمل (اضغط للتراجع)';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String allFilterCount(int count) {
    return 'الكل ($count)';
  }

  @override
  String unreadFilterCount(int count) {
    return 'غير مقروء ($count)';
  }

  @override
  String get noNotificationsYet => 'لا توجد إشعارات بعد';

  @override
  String get noUnreadNotifications => 'لا توجد إشعارات غير مقروءة';

  @override
  String get sendNotificationTitle => 'إرسال إشعار';

  @override
  String get audienceLabel => 'الجمهور';

  @override
  String get audienceAll => 'الكل';

  @override
  String get audienceTrainers => 'جميع المدربين';

  @override
  String get audienceTrainees => 'جميع المتدربين';

  @override
  String get audienceVip => 'VIP';

  @override
  String get audienceRegular => 'عادي';

  @override
  String get audienceOnePerson => 'شخص واحد';

  @override
  String get selectRecipientLabel => 'اختر الشخص';

  @override
  String get notificationTitleLabel => 'العنوان';

  @override
  String get notificationBodyLabel => 'الرسالة';

  @override
  String get livePreviewLabel => 'معاينة مباشرة';

  @override
  String toPrefix(String audience) {
    return 'إلى: $audience';
  }

  @override
  String get noPushServerNotice =>
      'ملاحظة: المستخدمون الذين أغلقوا التطبيق سيشاهدون الرسالة فور فتحهم للتطبيق.';

  @override
  String get notificationSentMsg => 'تم إرسال الإشعار';

  @override
  String get discountsTitle => 'الخصومات';

  @override
  String get activeAndScheduled => 'الخصومات النشطة والمجدولة';

  @override
  String get noDiscountsYet => 'لم يتم إنشاء خصومات بعد';

  @override
  String get createDiscount => 'إنشاء خصم';

  @override
  String get discountNameLabel => 'اسم الخصم';

  @override
  String get discountTypeLabel => 'النوع';

  @override
  String get discountTypePercentage => 'نسبة مئوية (%)';

  @override
  String get discountTypeFixed => 'مبلغ ثابت (ج.م)';

  @override
  String get discountValueLabel => 'القيمة';

  @override
  String get startDateLabel => 'تاريخ البداية';

  @override
  String get endDateLabel => 'تاريخ النهاية';

  @override
  String get appliesToLabel => 'ينطبق على';

  @override
  String get appliesToBoth => 'كلاهما';

  @override
  String get saveDiscount => 'حفظ الخصم';

  @override
  String get discountSavedMsg => 'تم حفظ الخصم';

  @override
  String get selectDiscountLabel => 'الخصم';

  @override
  String get noDiscountOption => 'بدون خصم';

  @override
  String get adminSubtitle => 'إدارة الصافى';

  @override
  String get dashboardTitle => 'الرئيسية';

  @override
  String get overviewPeriod => 'الفترة';

  @override
  String get netProfitLabel => 'صافي الربح';

  @override
  String get revenueLabel => 'الإيرادات';

  @override
  String get expensesLabel => 'المصروفات';

  @override
  String get activeSubsLabel => 'اشتراكات نشطة';

  @override
  String get expiring7dLabel => 'تنتهي خلال 7 أيام';

  @override
  String get traineesLabel => 'المتدربون';

  @override
  String get trainersLabel => 'المدربون';

  @override
  String get liveFloorTitle => 'المتواجدون الآن';

  @override
  String insideCount(int count) {
    return '$count بالداخل';
  }

  @override
  String get todayAttendanceLabel => 'حضور اليوم';

  @override
  String get utilitiesUsageTitle => 'استهلاك المرافق';

  @override
  String get electricityLabel => 'الكهرباء';

  @override
  String get waterLabel => 'المياه';

  @override
  String get noFinancialDataMonth =>
      'لا توجد إيرادات أو مصروفات مسجلة لهذا الشهر';

  @override
  String get expenseBreakdownTitle => 'توزيع المصروفات';

  @override
  String get expensesTitle => 'المصروفات';

  @override
  String get addExpenseTitle => 'إضافة مصروف';

  @override
  String get editExpenseTitle => 'تعديل مصروف';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get catElectricity => 'كهرباء';

  @override
  String get catWater => 'مياه';

  @override
  String get catMaintenance => 'صيانة';

  @override
  String get catSalaries => 'رواتب';

  @override
  String get catRent => 'إيجار';

  @override
  String get catOther => 'أخرى';

  @override
  String get amountEgpLabel => 'المبلغ (ج.م)';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get noteLabel => 'ملاحظة';

  @override
  String get kwhReadingLabel => 'قراءة العداد (كيلوواط/س)';

  @override
  String get m3ReadingLabel => 'قراءة العداد (م³)';

  @override
  String get saveExpense => 'حفظ المصروف';

  @override
  String get expenseSavedMsg => 'تم حفظ المصروف';

  @override
  String get noExpensesForMonth => 'لا توجد مصروفات مسجلة لهذا الشهر';

  @override
  String get noUtilityDataForMonth =>
      'لا توجد مصروفات كهرباء أو مياه مسجلة لهذه الفترة';

  @override
  String get vsPreviousPeriod => 'مقارنة بالفترة السابقة';

  @override
  String get notRecorded => 'غير مسجل';

  @override
  String get maintenanceTitle => 'الصيانة';

  @override
  String get equipmentStatusTitle => 'حالة المعدات';

  @override
  String get addEquipmentTitle => 'إضافة معدة';

  @override
  String get equipmentNameLabel => 'اسم المعدة';

  @override
  String get equipmentBrandLabel => 'الماركة';

  @override
  String get statusWorking => 'تعمل';

  @override
  String get statusNeedsService => 'تحتاج صيانة';

  @override
  String get statusOutOfOrder => 'خارج الخدمة';

  @override
  String get nextServiceLabel => 'الصيانة القادمة';

  @override
  String get serviceHistoryTitle => 'سجل الصيانة';

  @override
  String get noServiceHistory => 'لا يوجد سجل صيانة بعد';

  @override
  String get logMaintenanceTitle => 'تسجيل صيانة';

  @override
  String get equipmentLabel => 'المعدة';

  @override
  String get costEgpLabel => 'التكلفة (ج.م)';

  @override
  String get workPerformedLabel => 'الأعمال المنفذة';

  @override
  String get saveMaintenanceLog => 'حفظ سجل الصيانة';

  @override
  String get maintenanceSavedMsg => 'تم تسجيل الصيانة';

  @override
  String get requestAccountDeletion => 'طلب حذف الحساب';

  @override
  String get deletionRequestPending => 'طلب حذف الحساب قيد المراجعة';

  @override
  String get deletionRequestConfirmBody =>
      'إرسال طلب لحذف حسابك وبياناتك الشخصية نهائياً من الصافى. سيقوم المدير بتنفيذ الطلب يدوياً.';

  @override
  String get deletionReasonLabel => 'السبب (اختياري)';

  @override
  String get deletionRequestSubmittedMsg => 'تم إرسال طلب حذف الحساب';

  @override
  String get deletionRequestsTitle => 'طلبات حذف الحسابات';

  @override
  String get noDeletionRequests => 'لا توجد طلبات حذف حسابات معلقة';

  @override
  String get markDeletionCompleted => 'تحديد كمكتمل';
}
