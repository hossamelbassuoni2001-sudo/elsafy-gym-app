import 'package:intl/intl.dart';

/// Formats numbers and monetary amounts in Egyptian Pounds (EGP) with
/// thousand-separator commas and up to 2 decimal places.
abstract final class CurrencyFormatter {
  static String formatNumber(num value, {String locale = 'en'}) {
    return NumberFormat('#,##0.##', locale).format(value);
  }

  static String currencyLabel(String locale) =>
      locale == 'ar' ? 'ج.م' : 'EGP';

  static String formatEgp(num amount, {String locale = 'en'}) {
    final formatted = formatNumber(amount, locale: locale);
    return '$formatted ${currencyLabel(locale)}';
  }

  static String formatKwh(num value, {String locale = 'en'}) {
    final formatted = formatNumber(value, locale: locale);
    return locale == 'ar' ? '$formatted ك.و.س' : '$formatted kWh';
  }

  static String formatM3(num value, {String locale = 'en'}) {
    final formatted = formatNumber(value, locale: locale);
    return locale == 'ar' ? '$formatted م³' : '$formatted m³';
  }
}
