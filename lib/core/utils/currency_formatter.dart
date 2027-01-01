import 'package:intl/intl.dart';

/// Formats numbers and monetary amounts in Egyptian Pounds (EGP) with
/// thousand-separator commas and up to 2 decimal places.
abstract final class CurrencyFormatter {
  /// Normalizes Arabic-Indic digits (`٠-٩`), Eastern Arabic digits (`۰-۹`),
  /// Arabic decimal separator (`٫`), and strips thousand separators (`,` / `٬`)
  /// before parsing a [double].
  static double? parseNumber(String? raw) {
    if (raw == null) return null;
    final buf = StringBuffer();
    for (final code in raw.trim().runes) {
      if (code >= 0x0660 && code <= 0x0669) {
        buf.writeCharCode(0x30 + (code - 0x0660));
      } else if (code >= 0x06F0 && code <= 0x06F9) {
        buf.writeCharCode(0x30 + (code - 0x06F0));
      } else if (code == 0x066B) {
        buf.write('.');
      } else if (code == 0x2C || code == 0x066C || code == 0x20) {
        continue;
      } else {
        buf.writeCharCode(code);
      }
    }
    return double.tryParse(buf.toString());
  }

  static int? parseInt(String? raw) => parseNumber(raw)?.toInt();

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
