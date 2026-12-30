// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'El-Safy';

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
  String get dark => 'Dark';

  @override
  String get light => 'Light';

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
}
