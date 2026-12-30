import 'package:intl/intl.dart';

/// Formats monetary amounts in Egyptian Pounds (EGP).
abstract final class CurrencyFormatter {
  static String formatEgp(num amount, {String locale = 'en'}) {
    final formatted = NumberFormat('#,##0.##', locale).format(amount);
    return locale == 'ar' ? '$formatted ج.م' : '$formatted EGP';
  }
}
