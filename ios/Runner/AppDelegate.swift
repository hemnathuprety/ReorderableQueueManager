import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)

        let eventChannel = FlutterEventChannel(
            name: "np.com.hemnath/cpu_temperature_stream",
            binaryMessenger: controller.binaryMessenger
        )
        eventChannel.setStreamHandler(CpuTemperaturePlugin())

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
