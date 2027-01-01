import 'package:elsafy_gym_app/core/services/screen_protection_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('com.elsafy.gym/screen_protection');
  final recordedCalls = <MethodCall>[];

  setUp(() {
    recordedCalls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      recordedCalls.add(call);
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('ScreenProtectionService syncs native flag and handles iOS capture & screenshot callbacks', () async {
    final service = ScreenProtectionService();
    final emitted = <ScreenProtectionOverlayMode>[];
    final sub = service.overlayStream.listen(emitted.add);

    await service.initialize(forceEnabled: true);
    expect(service.isEnabled, isTrue);
    expect(recordedCalls.last.method, 'setSecure');
    expect(recordedCalls.last.arguments, {'enabled': true});

    service.handleAppLifecycleState(true);
    service.handleAppLifecycleState(false);

    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('onScreenRecordingChanged', true),
      ),
      (_) {},
    );

    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('onScreenshotTaken'),
      ),
      (_) {},
    );

    service.dismissScreenshotWarning();
    await Future<void>.delayed(Duration.zero);

    expect(emitted, [
      ScreenProtectionOverlayMode.appSwitcher,
      ScreenProtectionOverlayMode.none,
      ScreenProtectionOverlayMode.screenRecording,
      ScreenProtectionOverlayMode.screenshotWarning,
      ScreenProtectionOverlayMode.none,
    ]);

    await service.setEnabled(false);
    expect(service.isEnabled, isFalse);
    expect(recordedCalls.last.arguments, {'enabled': false});

    await sub.cancel();
    service.dispose();
  });
}
