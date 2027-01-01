import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'El Safy Gym'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Manage. Train. Progress.'**
  String get appTagline;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'GYM MANAGEMENT'**
  String get splashSubtitle;

  /// No description provided for @splashLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your gym workspace...'**
  String get splashLoading;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone number or email to continue.'**
  String get loginSubtitle;

  /// No description provided for @loginIdentifierLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone or email'**
  String get loginIdentifierLabel;

  /// No description provided for @loginIdentifierHint.
  ///
  /// In en, this message translates to:
  /// **'+20 10 0000 0000 or name@elsafy.app'**
  String get loginIdentifierHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgotPasswordDialogTitle;

  /// No description provided for @forgotPasswordDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address to receive a password reset link, or ask your gym admin/trainer for assistance.'**
  String get forgotPasswordDialogBody;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent.'**
  String get resetLinkSent;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @loginFooterNote.
  ///
  /// In en, this message translates to:
  /// **'New trainee? Ask your trainer at the front desk to activate your subscription.'**
  String get loginFooterNote;

  /// No description provided for @errorRequiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorRequiredField;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorAccountDisabled.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deactivated. Contact the gym admin.'**
  String get errorAccountDisabled;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @profileAndSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile & settings'**
  String get profileAndSettings;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubEn.
  ///
  /// In en, this message translates to:
  /// **'English (LTR)'**
  String get languageSubEn;

  /// No description provided for @languageSubAr.
  ///
  /// In en, this message translates to:
  /// **'Arabic (RTL)'**
  String get languageSubAr;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemMode;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated successfully.'**
  String get passwordUpdated;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appVersion;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @roleTrainer.
  ///
  /// In en, this message translates to:
  /// **'Trainer'**
  String get roleTrainer;

  /// No description provided for @roleTrainee.
  ///
  /// In en, this message translates to:
  /// **'Trainee'**
  String get roleTrainee;

  /// No description provided for @levelVip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get levelVip;

  /// No description provided for @levelRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get levelRegular;

  /// No description provided for @screenRecordingTitle.
  ///
  /// In en, this message translates to:
  /// **'Screen recording detected.'**
  String get screenRecordingTitle;

  /// No description provided for @screenRecordingBody.
  ///
  /// In en, this message translates to:
  /// **'Stop recording to continue.'**
  String get screenRecordingBody;

  /// No description provided for @screenshotWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Screenshot detected'**
  String get screenshotWarningTitle;

  /// No description provided for @screenshotWarningBody.
  ///
  /// In en, this message translates to:
  /// **'For your security, do not share screenshots of QR codes, access codes, or temporary passwords.'**
  String get screenshotWarningBody;

  /// No description provided for @gymSettings.
  ///
  /// In en, this message translates to:
  /// **'Gym settings'**
  String get gymSettings;

  /// No description provided for @maxSessionMinutes.
  ///
  /// In en, this message translates to:
  /// **'Max session duration (minutes)'**
  String get maxSessionMinutes;

  /// No description provided for @dashboardPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get dashboardPlaceholderTitle;

  /// No description provided for @trainerHomePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Trainer Workspace'**
  String get trainerHomePlaceholderTitle;

  /// No description provided for @traineeHomePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Trainee Home'**
  String get traineeHomePlaceholderTitle;

  /// No description provided for @comingInNextPhase.
  ///
  /// In en, this message translates to:
  /// **'Full module arrives in the next build phase.'**
  String get comingInNextPhase;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// No description provided for @navCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get navCheckIn;

  /// No description provided for @navTrainees.
  ///
  /// In en, this message translates to:
  /// **'Trainees'**
  String get navTrainees;

  /// No description provided for @navPractices.
  ///
  /// In en, this message translates to:
  /// **'Practices'**
  String get navPractices;

  /// No description provided for @navNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get navMembers;

  /// No description provided for @navFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get navFinance;

  /// No description provided for @navMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get navMaintenance;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @trainersTitle.
  ///
  /// In en, this message translates to:
  /// **'Trainers'**
  String get trainersTitle;

  /// No description provided for @activeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String activeCount(int count);

  /// No description provided for @onDuty.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get onDuty;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @addTrainer.
  ///
  /// In en, this message translates to:
  /// **'Add trainer'**
  String get addTrainer;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @createTrainerAccount.
  ///
  /// In en, this message translates to:
  /// **'Create trainer account'**
  String get createTrainerAccount;

  /// No description provided for @trainerCreated.
  ///
  /// In en, this message translates to:
  /// **'Trainer account created'**
  String get trainerCreated;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @noTrainersYet.
  ///
  /// In en, this message translates to:
  /// **'No trainers yet'**
  String get noTrainersYet;

  /// No description provided for @traineesTitle.
  ///
  /// In en, this message translates to:
  /// **'Trainees'**
  String get traineesTitle;

  /// No description provided for @searchTraineeHint.
  ///
  /// In en, this message translates to:
  /// **'Search trainee...'**
  String get searchTraineeHint;

  /// No description provided for @newButton.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newButton;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get filterActive;

  /// No description provided for @filterExpiring.
  ///
  /// In en, this message translates to:
  /// **'Expiring'**
  String get filterExpiring;

  /// No description provided for @filterExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get filterExpired;

  /// No description provided for @newSubscriptionsSection.
  ///
  /// In en, this message translates to:
  /// **'New subscriptions'**
  String get newSubscriptionsSection;

  /// No description provided for @allTraineesSection.
  ///
  /// In en, this message translates to:
  /// **'All trainees'**
  String get allTraineesSection;

  /// No description provided for @daysLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'{days} days left'**
  String daysLeftLabel(int days);

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get statusExpiringSoon;

  /// No description provided for @statusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get statusExpired;

  /// No description provided for @noTraineesFound.
  ///
  /// In en, this message translates to:
  /// **'No trainees found'**
  String get noTraineesFound;

  /// No description provided for @newSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'New subscription'**
  String get newSubscriptionTitle;

  /// No description provided for @renewSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Renew subscription'**
  String get renewSubscriptionTitle;

  /// No description provided for @traineeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Trainee name'**
  String get traineeNameLabel;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get levelLabel;

  /// No description provided for @regularRate.
  ///
  /// In en, this message translates to:
  /// **'Regular (300 EGP/mo)'**
  String get regularRate;

  /// No description provided for @vipRate.
  ///
  /// In en, this message translates to:
  /// **'VIP (500 EGP/mo)'**
  String get vipRate;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @monthsCount.
  ///
  /// In en, this message translates to:
  /// **'{months} months'**
  String monthsCount(int months);

  /// No description provided for @oneMonth.
  ///
  /// In en, this message translates to:
  /// **'1 month (30 days)'**
  String get oneMonth;

  /// No description provided for @threeMonths.
  ///
  /// In en, this message translates to:
  /// **'3 months (90 days)'**
  String get threeMonths;

  /// No description provided for @sixMonths.
  ///
  /// In en, this message translates to:
  /// **'6 months (180 days)'**
  String get sixMonths;

  /// No description provided for @twelveMonths.
  ///
  /// In en, this message translates to:
  /// **'12 months (365 days)'**
  String get twelveMonths;

  /// No description provided for @basePrice.
  ///
  /// In en, this message translates to:
  /// **'Base price'**
  String get basePrice;

  /// No description provided for @discountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discountLabel;

  /// No description provided for @finalTotal.
  ///
  /// In en, this message translates to:
  /// **'Final total'**
  String get finalTotal;

  /// No description provided for @amountPaidEgp.
  ///
  /// In en, this message translates to:
  /// **'Amount paid (EGP)'**
  String get amountPaidEgp;

  /// No description provided for @activateSubscription.
  ///
  /// In en, this message translates to:
  /// **'Activate subscription'**
  String get activateSubscription;

  /// No description provided for @subscriptionActivated.
  ///
  /// In en, this message translates to:
  /// **'Subscription activated'**
  String get subscriptionActivated;

  /// No description provided for @sixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit check-in code'**
  String get sixDigitCode;

  /// No description provided for @temporaryPassword.
  ///
  /// In en, this message translates to:
  /// **'Temporary login password'**
  String get temporaryPassword;

  /// No description provided for @screenProtectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Protected screen: screenshots are disabled'**
  String get screenProtectedNotice;

  /// No description provided for @traineeDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trainee details'**
  String get traineeDetailsTitle;

  /// No description provided for @membershipLevel.
  ///
  /// In en, this message translates to:
  /// **'Membership level'**
  String get membershipLevel;

  /// No description provided for @vipPracticesHint.
  ///
  /// In en, this message translates to:
  /// **'VIP includes custom trainer practices'**
  String get vipPracticesHint;

  /// No description provided for @currentSubscription.
  ///
  /// In en, this message translates to:
  /// **'Current subscription'**
  String get currentSubscription;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @planLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planLabel;

  /// No description provided for @amountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get amountPaid;

  /// No description provided for @renewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Renew subscription'**
  String get renewSubscription;

  /// No description provided for @confirmLevelChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change membership level'**
  String get confirmLevelChangeTitle;

  /// No description provided for @upgradePriceDiffBody.
  ///
  /// In en, this message translates to:
  /// **'Upgrading to VIP records a price difference of {amount}.'**
  String upgradePriceDiffBody(String amount);

  /// No description provided for @downgradeWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Downgrading to Regular hides VIP practices for this trainee.'**
  String get downgradeWarningBody;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @subscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsTitle;

  /// No description provided for @searchSubscriptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by trainee name...'**
  String get searchSubscriptionsHint;

  /// No description provided for @subscriptionDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription details'**
  String get subscriptionDetailsTitle;

  /// No description provided for @planAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Plan & payment'**
  String get planAndPayment;

  /// No description provided for @recordedBy.
  ///
  /// In en, this message translates to:
  /// **'Recorded by'**
  String get recordedBy;

  /// No description provided for @noSubscriptionsFound.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions found'**
  String get noSubscriptionsFound;

  /// No description provided for @checkInTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkInTitle;

  /// No description provided for @currentlyInGymCount.
  ///
  /// In en, this message translates to:
  /// **'Currently in gym ({count})'**
  String currentlyInGymCount(int count);

  /// No description provided for @alignTraineeQr.
  ///
  /// In en, this message translates to:
  /// **'Align trainee QR code'**
  String get alignTraineeQr;

  /// No description provided for @scansAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Scans automatically on detection'**
  String get scansAutomatically;

  /// No description provided for @toggleFlash.
  ///
  /// In en, this message translates to:
  /// **'Toggle flash'**
  String get toggleFlash;

  /// No description provided for @enterTraineeCode.
  ///
  /// In en, this message translates to:
  /// **'Enter trainee code'**
  String get enterTraineeCode;

  /// No description provided for @enterTraineeCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Use the 6-digit code if the camera cannot scan.'**
  String get enterTraineeCodeHint;

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyCode;

  /// No description provided for @checkInSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkInSuccessTitle;

  /// No description provided for @checkInRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-in rejected'**
  String get checkInRejectedTitle;

  /// No description provided for @alreadyCheckedInToday.
  ///
  /// In en, this message translates to:
  /// **'Trainee already checked in today.'**
  String get alreadyCheckedInToday;

  /// No description provided for @subscriptionExpiredError.
  ///
  /// In en, this message translates to:
  /// **'Subscription is expired. Please renew before check-in.'**
  String get subscriptionExpiredError;

  /// No description provided for @traineeNotFoundError.
  ///
  /// In en, this message translates to:
  /// **'No trainee matched this QR or 6-digit code.'**
  String get traineeNotFoundError;

  /// No description provided for @backToCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Check-in'**
  String get backToCheckIn;

  /// No description provided for @currentlyInGymTitle.
  ///
  /// In en, this message translates to:
  /// **'Currently in Gym'**
  String get currentlyInGymTitle;

  /// No description provided for @activeCountBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} Active'**
  String activeCountBadge(int count);

  /// No description provided for @traineesInsideCount.
  ///
  /// In en, this message translates to:
  /// **'{count} trainees inside'**
  String traineesInsideCount(int count);

  /// No description provided for @longSessionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} long'**
  String longSessionsCount(int count);

  /// No description provided for @searchByNameOrCode.
  ///
  /// In en, this message translates to:
  /// **'Search by name or code...'**
  String get searchByNameOrCode;

  /// No description provided for @checkedInAt.
  ///
  /// In en, this message translates to:
  /// **'Checked in at {time}'**
  String checkedInAt(String time);

  /// No description provided for @activeInGym.
  ///
  /// In en, this message translates to:
  /// **'Active in Gym'**
  String get activeInGym;

  /// No description provided for @missedCheckoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Missed check-out'**
  String get missedCheckoutLabel;

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End Session'**
  String get endSession;

  /// No description provided for @noOneInGym.
  ///
  /// In en, this message translates to:
  /// **'No trainees currently in the gym'**
  String get noOneInGym;

  /// No description provided for @endSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End Session'**
  String get endSessionTitle;

  /// No description provided for @confirmEndSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End this training session?'**
  String get confirmEndSessionTitle;

  /// No description provided for @confirmEndSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This marks the trainee as departed and records your trainer ID.'**
  String get confirmEndSessionBody;

  /// No description provided for @sessionEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Session ended'**
  String get sessionEndedTitle;

  /// No description provided for @alreadyCheckedOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Already checked out'**
  String get alreadyCheckedOutTitle;

  /// No description provided for @alreadyCheckedOutBody.
  ///
  /// In en, this message translates to:
  /// **'This session was already completed.'**
  String get alreadyCheckedOutBody;

  /// No description provided for @backToCurrentlyInGym.
  ///
  /// In en, this message translates to:
  /// **'Back to Currently in Gym'**
  String get backToCurrentlyInGym;

  /// No description provided for @exitScannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Scanner'**
  String get exitScannerTitle;

  /// No description provided for @pointAtExitQr.
  ///
  /// In en, this message translates to:
  /// **'Point at the QR code at the gym exit'**
  String get pointAtExitQr;

  /// No description provided for @checkoutRecordsAuto.
  ///
  /// In en, this message translates to:
  /// **'Check-out records automatically'**
  String get checkoutRecordsAuto;

  /// No description provided for @scanExitQr.
  ///
  /// In en, this message translates to:
  /// **'Scan exit QR'**
  String get scanExitQr;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @invalidExitQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid exit QR'**
  String get invalidExitQrTitle;

  /// No description provided for @invalidExitQrBody.
  ///
  /// In en, this message translates to:
  /// **'This QR code is not valid for gym exit.'**
  String get invalidExitQrBody;

  /// No description provided for @noActiveSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'No active session'**
  String get noActiveSessionTitle;

  /// No description provided for @noActiveSessionBody.
  ///
  /// In en, this message translates to:
  /// **'You do not have an active gym session to check out from.'**
  String get noActiveSessionBody;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'Check-out could not be recorded. Please reconnect and retry.'**
  String get offlineBody;

  /// No description provided for @cameraDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera permission denied'**
  String get cameraDeniedTitle;

  /// No description provided for @cameraDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in settings to scan the exit QR code.'**
  String get cameraDeniedBody;

  /// No description provided for @sessionCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get sessionCompleteTitle;

  /// No description provided for @sessionCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Great workout! Your check-out has been recorded.'**
  String get sessionCompleteBody;

  /// No description provided for @durationLabelShort.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabelShort;

  /// No description provided for @checkInsToday.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get checkInsToday;

  /// No description provided for @departedToday.
  ///
  /// In en, this message translates to:
  /// **'Departed'**
  String get departedToday;

  /// No description provided for @missedToday.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get missedToday;

  /// No description provided for @activeInGymTab.
  ///
  /// In en, this message translates to:
  /// **'Active in Gym ({count})'**
  String activeInGymTab(int count);

  /// No description provided for @leftTodayTab.
  ///
  /// In en, this message translates to:
  /// **'Left today ({count})'**
  String leftTodayTab(int count);

  /// No description provided for @methodExitQr.
  ///
  /// In en, this message translates to:
  /// **'Exit QR'**
  String get methodExitQr;

  /// No description provided for @methodTrainer.
  ///
  /// In en, this message translates to:
  /// **'Trainer'**
  String get methodTrainer;

  /// No description provided for @methodAutoClosed.
  ///
  /// In en, this message translates to:
  /// **'Auto-closed'**
  String get methodAutoClosed;

  /// No description provided for @avgDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Avg duration'**
  String get avgDurationLabel;

  /// No description provided for @exitQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit QR'**
  String get exitQrTitle;

  /// No description provided for @exitGateTitle.
  ///
  /// In en, this message translates to:
  /// **'El-Safy Exit Gate'**
  String get exitGateTitle;

  /// No description provided for @exitGateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print and place this QR code at the gym exit door.'**
  String get exitGateSubtitle;

  /// No description provided for @generateNewCode.
  ///
  /// In en, this message translates to:
  /// **'Generate new code'**
  String get generateNewCode;

  /// No description provided for @rotateWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Warning: invalidates printed QR'**
  String get rotateWarningTitle;

  /// No description provided for @rotateWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Generating a new code will immediately stop the current printed exit QR from working.'**
  String get rotateWarningBody;

  /// No description provided for @keepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Keep current'**
  String get keepCurrent;

  /// No description provided for @confirmNewCode.
  ///
  /// In en, this message translates to:
  /// **'Confirm new code'**
  String get confirmNewCode;

  /// No description provided for @maxSessionLengthTitle.
  ///
  /// In en, this message translates to:
  /// **'Maximum session length'**
  String get maxSessionLengthTitle;

  /// No description provided for @maxSessionLengthDesc.
  ///
  /// In en, this message translates to:
  /// **'Auto-close sessions and mark as Missed check-out after:'**
  String get maxSessionLengthDesc;

  /// No description provided for @attendanceReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance Report'**
  String get attendanceReportTitle;

  /// No description provided for @noAttendanceForDate.
  ///
  /// In en, this message translates to:
  /// **'No attendance records for this date'**
  String get noAttendanceForDate;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMyQr.
  ///
  /// In en, this message translates to:
  /// **'My QR'**
  String get navMyQr;

  /// No description provided for @welcomeBackComma.
  ///
  /// In en, this message translates to:
  /// **'Welcome back,'**
  String get welcomeBackComma;

  /// No description provided for @expiringSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Expiring soon'**
  String get expiringSoonTitle;

  /// No description provided for @expiringSoonBody.
  ///
  /// In en, this message translates to:
  /// **'{days} days left. Renew at reception to keep access.'**
  String expiringSoonBody(int days);

  /// No description provided for @subscriptionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription expired'**
  String get subscriptionExpiredTitle;

  /// No description provided for @subscriptionExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'Your plan ended. Visit reception to renew.'**
  String get subscriptionExpiredBody;

  /// No description provided for @daysLeftWord.
  ///
  /// In en, this message translates to:
  /// **'days left'**
  String get daysLeftWord;

  /// No description provided for @recentAttendanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent attendance'**
  String get recentAttendanceTitle;

  /// No description provided for @noAttendanceYet.
  ///
  /// In en, this message translates to:
  /// **'No attendance records yet'**
  String get noAttendanceYet;

  /// No description provided for @checkedInBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'You are checked in'**
  String get checkedInBannerTitle;

  /// No description provided for @scanExitQrAction.
  ///
  /// In en, this message translates to:
  /// **'Scan Exit QR'**
  String get scanExitQrAction;

  /// No description provided for @pendingUpgradeTitle.
  ///
  /// In en, this message translates to:
  /// **'VIP upgrade pending'**
  String get pendingUpgradeTitle;

  /// No description provided for @pendingUpgradeBody.
  ///
  /// In en, this message translates to:
  /// **'Request code {code} · Pay at reception for trainer confirmation.'**
  String pendingUpgradeBody(String code);

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get cancelRequest;

  /// No description provided for @myQrTitle.
  ///
  /// In en, this message translates to:
  /// **'My QR'**
  String get myQrTitle;

  /// No description provided for @showQrToTrainer.
  ///
  /// In en, this message translates to:
  /// **'Show this code to your trainer at check-in.'**
  String get showQrToTrainer;

  /// No description provided for @upgradeToVipTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to VIP'**
  String get upgradeToVipTitle;

  /// No description provided for @trainSmarterWithVip.
  ///
  /// In en, this message translates to:
  /// **'Train smarter with VIP'**
  String get trainSmarterWithVip;

  /// No description provided for @vipBenefitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get personalized workouts built by your trainer, delivered straight to your app.'**
  String get vipBenefitsSubtitle;

  /// No description provided for @featuresLabel.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get featuresLabel;

  /// No description provided for @featureQrCheckIn.
  ///
  /// In en, this message translates to:
  /// **'QR check-in'**
  String get featureQrCheckIn;

  /// No description provided for @featureSubTracking.
  ///
  /// In en, this message translates to:
  /// **'Subscription tracking'**
  String get featureSubTracking;

  /// No description provided for @featureNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get featureNotifications;

  /// No description provided for @featureVipPractices.
  ///
  /// In en, this message translates to:
  /// **'Personalized practices from a trainer'**
  String get featureVipPractices;

  /// No description provided for @chooseUpgradeOption.
  ///
  /// In en, this message translates to:
  /// **'Choose upgrade option'**
  String get chooseUpgradeOption;

  /// No description provided for @upgradeRemainingDaysOption.
  ///
  /// In en, this message translates to:
  /// **'Upgrade for remaining days'**
  String get upgradeRemainingDaysOption;

  /// No description provided for @renewAsVipOption.
  ///
  /// In en, this message translates to:
  /// **'Renew as VIP'**
  String get renewAsVipOption;

  /// No description provided for @upgradeBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Breakdown'**
  String get upgradeBreakdownTitle;

  /// No description provided for @remainingRegularDays.
  ///
  /// In en, this message translates to:
  /// **'Remaining regular days'**
  String get remainingRegularDays;

  /// No description provided for @totalAmountDue.
  ///
  /// In en, this message translates to:
  /// **'Total amount due'**
  String get totalAmountDue;

  /// No description provided for @payAtReceptionNote.
  ///
  /// In en, this message translates to:
  /// **'Tap confirm to generate a payment request code. Pay at reception so a trainer can confirm and activate your VIP status.'**
  String get payAtReceptionNote;

  /// No description provided for @confirmAndSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Confirm & send request'**
  String get confirmAndSendRequest;

  /// No description provided for @requestSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get requestSentTitle;

  /// No description provided for @requestSentBody.
  ///
  /// In en, this message translates to:
  /// **'Show this request code at reception to pay and activate VIP.'**
  String get requestSentBody;

  /// No description provided for @requestCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Request code'**
  String get requestCodeLabel;

  /// No description provided for @upgradeRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Requests'**
  String get upgradeRequestsTitle;

  /// No description provided for @pendingRequestsTab.
  ///
  /// In en, this message translates to:
  /// **'Pending ({count})'**
  String pendingRequestsTab(int count);

  /// No description provided for @confirmUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmUpgrade;

  /// No description provided for @rejectUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectUpgrade;

  /// No description provided for @noPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending upgrade requests'**
  String get noPendingRequests;

  /// No description provided for @upgradeConfirmedMsg.
  ///
  /// In en, this message translates to:
  /// **'VIP upgrade confirmed ({amount})'**
  String upgradeConfirmedMsg(String amount);

  /// No description provided for @practiceBuilderTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice builder'**
  String get practiceBuilderTitle;

  /// No description provided for @selectVipTrainees.
  ///
  /// In en, this message translates to:
  /// **'VIP trainees'**
  String get selectVipTrainees;

  /// No description provided for @noVipTrainees.
  ///
  /// In en, this message translates to:
  /// **'No active VIP trainees found'**
  String get noVipTrainees;

  /// No description provided for @practiceTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Practice title'**
  String get practiceTitleLabel;

  /// No description provided for @scheduledDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Scheduled date'**
  String get scheduledDateLabel;

  /// No description provided for @exerciseNumber.
  ///
  /// In en, this message translates to:
  /// **'Exercise {index}'**
  String exerciseNumber(int index);

  /// No description provided for @exerciseNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseNameLabel;

  /// No description provided for @setsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get setsLabel;

  /// No description provided for @repsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repsLabel;

  /// No description provided for @restLabel.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restLabel;

  /// No description provided for @coachingNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Coaching notes'**
  String get coachingNotesLabel;

  /// No description provided for @videoLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Video link (https://)'**
  String get videoLinkLabel;

  /// No description provided for @invalidHttpsUrl.
  ///
  /// In en, this message translates to:
  /// **'Must be a valid https:// link'**
  String get invalidHttpsUrl;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get addExercise;

  /// No description provided for @sendPractice.
  ///
  /// In en, this message translates to:
  /// **'Send practice to trainee(s)'**
  String get sendPractice;

  /// No description provided for @practiceSentMsg.
  ///
  /// In en, this message translates to:
  /// **'Practice sent to VIP trainees'**
  String get practiceSentMsg;

  /// No description provided for @sentPracticesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sent practices'**
  String get sentPracticesTitle;

  /// No description provided for @buildNewPractice.
  ///
  /// In en, this message translates to:
  /// **'Build new VIP practice'**
  String get buildNewPractice;

  /// No description provided for @noSentPractices.
  ///
  /// In en, this message translates to:
  /// **'No practices sent yet'**
  String get noSentPractices;

  /// No description provided for @practiceDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get practiceDone;

  /// No description provided for @practiceNotDone.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get practiceNotDone;

  /// No description provided for @vipPracticesTitle.
  ///
  /// In en, this message translates to:
  /// **'Practices'**
  String get vipPracticesTitle;

  /// No description provided for @noPracticesYet.
  ///
  /// In en, this message translates to:
  /// **'No practices assigned yet'**
  String get noPracticesYet;

  /// No description provided for @exercisesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} exercises'**
  String exercisesCountLabel(int count);

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @yesterdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterdayLabel;

  /// No description provided for @exercisesChecklist.
  ///
  /// In en, this message translates to:
  /// **'Exercises checklist'**
  String get exercisesChecklist;

  /// No description provided for @completedCounter.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} completed'**
  String completedCounter(int done, int total);

  /// No description provided for @formVideo.
  ///
  /// In en, this message translates to:
  /// **'Form video'**
  String get formVideo;

  /// No description provided for @markAsDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markAsDone;

  /// No description provided for @markAsNotDone.
  ///
  /// In en, this message translates to:
  /// **'Completed (tap to undo)'**
  String get markAsNotDone;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @allFilterCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String allFilterCount(int count);

  /// No description provided for @unreadFilterCount.
  ///
  /// In en, this message translates to:
  /// **'Unread ({count})'**
  String unreadFilterCount(int count);

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noUnreadNotifications.
  ///
  /// In en, this message translates to:
  /// **'All caught up! No unread notifications.'**
  String get noUnreadNotifications;

  /// No description provided for @sendNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Send notification'**
  String get sendNotificationTitle;

  /// No description provided for @audienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get audienceLabel;

  /// No description provided for @audienceAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get audienceAll;

  /// No description provided for @audienceTrainers.
  ///
  /// In en, this message translates to:
  /// **'All trainers'**
  String get audienceTrainers;

  /// No description provided for @audienceTrainees.
  ///
  /// In en, this message translates to:
  /// **'All trainees'**
  String get audienceTrainees;

  /// No description provided for @audienceVip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get audienceVip;

  /// No description provided for @audienceRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get audienceRegular;

  /// No description provided for @audienceOnePerson.
  ///
  /// In en, this message translates to:
  /// **'One person'**
  String get audienceOnePerson;

  /// No description provided for @selectRecipientLabel.
  ///
  /// In en, this message translates to:
  /// **'Select person'**
  String get selectRecipientLabel;

  /// No description provided for @notificationTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get notificationTitleLabel;

  /// No description provided for @notificationBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get notificationBodyLabel;

  /// No description provided for @livePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Live preview'**
  String get livePreviewLabel;

  /// No description provided for @toPrefix.
  ///
  /// In en, this message translates to:
  /// **'To: {audience}'**
  String toPrefix(String audience);

  /// No description provided for @noPushServerNotice.
  ///
  /// In en, this message translates to:
  /// **'Note: Users whose app is closed will see this message as soon as they open the app.'**
  String get noPushServerNotice;

  /// No description provided for @notificationSentMsg.
  ///
  /// In en, this message translates to:
  /// **'Notification sent'**
  String get notificationSentMsg;

  /// No description provided for @discountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get discountsTitle;

  /// No description provided for @activeAndScheduled.
  ///
  /// In en, this message translates to:
  /// **'Active & scheduled'**
  String get activeAndScheduled;

  /// No description provided for @noDiscountsYet.
  ///
  /// In en, this message translates to:
  /// **'No discounts created yet'**
  String get noDiscountsYet;

  /// No description provided for @createDiscount.
  ///
  /// In en, this message translates to:
  /// **'Create discount'**
  String get createDiscount;

  /// No description provided for @discountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount name'**
  String get discountNameLabel;

  /// No description provided for @discountTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get discountTypeLabel;

  /// No description provided for @discountTypePercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage (%)'**
  String get discountTypePercentage;

  /// No description provided for @discountTypeFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed (EGP)'**
  String get discountTypeFixed;

  /// No description provided for @discountValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get discountValueLabel;

  /// No description provided for @startDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDateLabel;

  /// No description provided for @endDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDateLabel;

  /// No description provided for @appliesToLabel.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get appliesToLabel;

  /// No description provided for @appliesToBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get appliesToBoth;

  /// No description provided for @saveDiscount.
  ///
  /// In en, this message translates to:
  /// **'Save discount'**
  String get saveDiscount;

  /// No description provided for @discountSavedMsg.
  ///
  /// In en, this message translates to:
  /// **'Discount saved'**
  String get discountSavedMsg;

  /// No description provided for @selectDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get selectDiscountLabel;

  /// No description provided for @noDiscountOption.
  ///
  /// In en, this message translates to:
  /// **'No discount'**
  String get noDiscountOption;

  /// No description provided for @adminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'El Safy Gym Admin'**
  String get adminSubtitle;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @overviewPeriod.
  ///
  /// In en, this message translates to:
  /// **'Overview period'**
  String get overviewPeriod;

  /// No description provided for @netProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Net profit'**
  String get netProfitLabel;

  /// No description provided for @revenueLabel.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenueLabel;

  /// No description provided for @expensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesLabel;

  /// No description provided for @activeSubsLabel.
  ///
  /// In en, this message translates to:
  /// **'Active subs'**
  String get activeSubsLabel;

  /// No description provided for @expiring7dLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiring (7d)'**
  String get expiring7dLabel;

  /// No description provided for @traineesLabel.
  ///
  /// In en, this message translates to:
  /// **'Trainees'**
  String get traineesLabel;

  /// No description provided for @trainersLabel.
  ///
  /// In en, this message translates to:
  /// **'Trainers'**
  String get trainersLabel;

  /// No description provided for @liveFloorTitle.
  ///
  /// In en, this message translates to:
  /// **'Active in Gym'**
  String get liveFloorTitle;

  /// No description provided for @insideCount.
  ///
  /// In en, this message translates to:
  /// **'{count} inside'**
  String insideCount(int count);

  /// No description provided for @todayAttendanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Today attendance'**
  String get todayAttendanceLabel;

  /// No description provided for @utilitiesUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'Utilities usage'**
  String get utilitiesUsageTitle;

  /// No description provided for @electricityLabel.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get electricityLabel;

  /// No description provided for @waterLabel.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get waterLabel;

  /// No description provided for @noFinancialDataMonth.
  ///
  /// In en, this message translates to:
  /// **'No revenue or expenses recorded for this month'**
  String get noFinancialDataMonth;

  /// No description provided for @expenseBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses breakdown'**
  String get expenseBreakdownTitle;

  /// No description provided for @expensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesTitle;

  /// No description provided for @addExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpenseTitle;

  /// No description provided for @editExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get editExpenseTitle;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @catElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get catElectricity;

  /// No description provided for @catWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get catWater;

  /// No description provided for @catMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get catMaintenance;

  /// No description provided for @catSalaries.
  ///
  /// In en, this message translates to:
  /// **'Salaries'**
  String get catSalaries;

  /// No description provided for @catRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get catRent;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @amountEgpLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (EGP)'**
  String get amountEgpLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @kwhReadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Meter reading (kWh)'**
  String get kwhReadingLabel;

  /// No description provided for @m3ReadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Meter reading (m³)'**
  String get m3ReadingLabel;

  /// No description provided for @saveExpense.
  ///
  /// In en, this message translates to:
  /// **'Save expense'**
  String get saveExpense;

  /// No description provided for @expenseSavedMsg.
  ///
  /// In en, this message translates to:
  /// **'Expense saved'**
  String get expenseSavedMsg;

  /// No description provided for @noExpensesForMonth.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded for this month'**
  String get noExpensesForMonth;

  /// No description provided for @noUtilityDataForMonth.
  ///
  /// In en, this message translates to:
  /// **'No utility expenses recorded for this period'**
  String get noUtilityDataForMonth;

  /// No description provided for @vsPreviousPeriod.
  ///
  /// In en, this message translates to:
  /// **'vs previous period'**
  String get vsPreviousPeriod;

  /// No description provided for @notRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get notRecorded;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenanceTitle;

  /// No description provided for @equipmentStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Equipment status'**
  String get equipmentStatusTitle;

  /// No description provided for @addEquipmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add equipment'**
  String get addEquipmentTitle;

  /// No description provided for @equipmentNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Equipment name'**
  String get equipmentNameLabel;

  /// No description provided for @equipmentBrandLabel.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get equipmentBrandLabel;

  /// No description provided for @statusWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get statusWorking;

  /// No description provided for @statusNeedsService.
  ///
  /// In en, this message translates to:
  /// **'Needs service'**
  String get statusNeedsService;

  /// No description provided for @statusOutOfOrder.
  ///
  /// In en, this message translates to:
  /// **'Out of order'**
  String get statusOutOfOrder;

  /// No description provided for @nextServiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Next service'**
  String get nextServiceLabel;

  /// No description provided for @serviceHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Service history'**
  String get serviceHistoryTitle;

  /// No description provided for @noServiceHistory.
  ///
  /// In en, this message translates to:
  /// **'No service history yet'**
  String get noServiceHistory;

  /// No description provided for @logMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Log maintenance'**
  String get logMaintenanceTitle;

  /// No description provided for @equipmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipmentLabel;

  /// No description provided for @costEgpLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost (EGP)'**
  String get costEgpLabel;

  /// No description provided for @workPerformedLabel.
  ///
  /// In en, this message translates to:
  /// **'Work performed'**
  String get workPerformedLabel;

  /// No description provided for @saveMaintenanceLog.
  ///
  /// In en, this message translates to:
  /// **'Save maintenance log'**
  String get saveMaintenanceLog;

  /// No description provided for @maintenanceSavedMsg.
  ///
  /// In en, this message translates to:
  /// **'Maintenance logged'**
  String get maintenanceSavedMsg;

  /// No description provided for @requestAccountDeletion.
  ///
  /// In en, this message translates to:
  /// **'Request account deletion'**
  String get requestAccountDeletion;

  /// No description provided for @deletionRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Deletion request pending'**
  String get deletionRequestPending;

  /// No description provided for @deletionRequestConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Submit a request to permanently delete your El-Safy account and personal data. An admin will process it manually.'**
  String get deletionRequestConfirmBody;

  /// No description provided for @deletionReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get deletionReasonLabel;

  /// No description provided for @deletionRequestSubmittedMsg.
  ///
  /// In en, this message translates to:
  /// **'Account deletion request submitted'**
  String get deletionRequestSubmittedMsg;

  /// No description provided for @deletionRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Account deletion requests'**
  String get deletionRequestsTitle;

  /// No description provided for @noDeletionRequests.
  ///
  /// In en, this message translates to:
  /// **'No pending account deletion requests'**
  String get noDeletionRequests;

  /// No description provided for @markDeletionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark completed'**
  String get markDeletionCompleted;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
