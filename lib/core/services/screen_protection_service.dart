import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Protection state surfaced to the root UI overlay.
enum ScreenProtectionOverlayMode {
  none,
  screenRecording,
  appSwitcher,
  screenshotWarning,
}

/// Encapsulates Android FLAG_SECURE and iOS recording/app-switcher protection.
///
/// Enabled by default in release builds (`kReleaseMode`) and switchable in debug
/// builds so emulator screenshots remain possible during development.
class ScreenProtectionService {
  static const MethodChannel _channel =
      MethodChannel('com.elsafy.gym/screen_protection');

  bool _enabled = kReleaseMode;
  final _overlayController =
      StreamController<ScreenProtectionOverlayMode>.broadcast();

  bool get isEnabled => _enabled;

  Stream<ScreenProtectionOverlayMode> get overlayStream =>
      _overlayController.stream;

  Future<void> initialize({bool? forceEnabled}) async {
    _enabled = forceEnabled ?? kReleaseMode;
    _channel.setMethodCallHandler(_handleNativeCallback);
    await _syncNativeFlag();
  }

  Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
    if (!enabled) {
      _overlayController.add(ScreenProtectionOverlayMode.none);
    }
    await _syncNativeFlag();
  }

  /// Called by AppLifecycleState changes so iOS/Android app switcher shows
  /// the privacy cover (`35-app-switcher-cover`) when protection is enabled.
  void handleAppLifecycleState(bool isInactiveOrPaused) {
    if (!_enabled) return;
    if (isInactiveOrPaused) {
      _overlayController.add(ScreenProtectionOverlayMode.appSwitcher);
    } else {
      _overlayController.add(ScreenProtectionOverlayMode.none);
    }
  }

  Future<void> _syncNativeFlag() async {
    if (kIsWeb) return;
    try {
      await _channel.invokeMethod<void>('setSecure', {'enabled': _enabled});
    } on MissingPluginException {
      // Safe fallback in unit tests or unsupported desktop targets.
    }
  }

  void dismissScreenshotWarning() {
    _overlayController.add(ScreenProtectionOverlayMode.none);
  }

  Future<dynamic> _handleNativeCallback(MethodCall call) async {
    if (!_enabled) return null;
    if (call.method == 'onScreenRecordingChanged') {
      final isCaptured = call.arguments as bool? ?? false;
      _overlayController.add(
        isCaptured
            ? ScreenProtectionOverlayMode.screenRecording
            : ScreenProtectionOverlayMode.none,
      );
    } else if (call.method == 'onScreenshotTaken') {
      _overlayController.add(ScreenProtectionOverlayMode.screenshotWarning);
    }
    return null;
  }

  void dispose() {
    _overlayController.close();
  }
}

final screenProtectionServiceProvider = Provider<ScreenProtectionService>((ref) {
  final service = ScreenProtectionService();
  ref.onDispose(service.dispose);
  return service;
});

final screenProtectionOverlayProvider =
    StreamProvider<ScreenProtectionOverlayMode>((ref) {
  return ref.watch(screenProtectionServiceProvider).overlayStream;
});
