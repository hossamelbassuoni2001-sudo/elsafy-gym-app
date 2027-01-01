import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var protectionChannel: MethodChannel?
  private var protectionEnabled = false

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(screenCaptureChanged),
      name: UIScreen.capturedDidChangeNotification,
      object: nil
    )
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(screenshotTaken),
      name: UIApplication.userDidTakeScreenshotNotification,
      object: nil
    )
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = MethodChannel(
      name: "com.elsafy.gym/screen_protection",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "setSecure" {
        let args = call.arguments as? [String: Any]
        self?.protectionEnabled = args?["enabled"] as? Bool ?? false
        self?.notifyCaptureState()
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    protectionChannel = channel
  }

  @objc private func screenCaptureChanged() {
    notifyCaptureState()
  }

  @objc private func screenshotTaken() {
    guard protectionEnabled else { return }
    protectionChannel?.invokeMethod("onScreenshotTaken", arguments: nil)
  }

  private func notifyCaptureState() {
    guard protectionEnabled else { return }
    let captured = UIScreen.main.isCaptured
    protectionChannel?.invokeMethod("onScreenRecordingChanged", arguments: captured)
  }
}
