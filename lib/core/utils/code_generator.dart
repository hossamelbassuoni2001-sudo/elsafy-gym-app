import 'dart:math';

/// Generates random QR tokens (no PII), 6-digit check-in codes, and temp passwords.
abstract final class CodeGenerator {
  static final _random = Random.secure();

  static String generateQrToken() {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List.generate(24, (_) => chars[_random.nextInt(chars.length)]).join();
  }

  static String generateCheckInCode() {
    final code = 100000 + _random.nextInt(900000);
    return code.toString();
  }

  static String generateTemporaryPassword() {
    final digits = 1000 + _random.nextInt(9000);
    return 'ES-$digits';
  }
}
