import 'package:intl/intl.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Helpers for gym local time (`Africa/Cairo`).
abstract final class CairoTime {
  static bool _initialized = false;
  static const String timeZoneName = 'Africa/Cairo';

  static void ensureInitialized() {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    _initialized = true;
  }

  static tz.Location get location {
    ensureInitialized();
    return tz.getLocation(timeZoneName);
  }

  static tz.TZDateTime now() => tz.TZDateTime.now(location);

  static tz.TZDateTime fromDateTime(DateTime dt) =>
      tz.TZDateTime.from(dt, location);

  /// Returns `yyyy-MM-dd` in `Africa/Cairo`.
  static String dateKey([DateTime? dateTime]) {
    final cairo = dateTime == null ? now() : fromDateTime(dateTime);
    return DateFormat('yyyy-MM-dd').format(cairo);
  }

  /// Canonical attendance document ID: `{traineeId}_{yyyy-MM-dd}`.
  static String attendanceDocId(String traineeId, [DateTime? dateTime]) {
    return '${traineeId}_${dateKey(dateTime)}';
  }

  /// Returns `[startUtc, endUtc)` for [year]/[month] in `Africa/Cairo`.
  static ({DateTime startUtc, DateTime endUtc}) monthBoundsUtc(
    int year,
    int month,
  ) {
    final startCairo = tz.TZDateTime(location, year, month, 1);
    final nextMonth = month == 12 ? 1 : month + 1;
    final nextYear = month == 12 ? year + 1 : year;
    final endCairo = tz.TZDateTime(location, nextYear, nextMonth, 1);
    return (startUtc: startCairo.toUtc(), endUtc: endCairo.toUtc());
  }
}
