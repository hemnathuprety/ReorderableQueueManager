import Flutter
import UIKit

class CpuTemperaturePlugin: NSObject, FlutterStreamHandler {

    func onListen(
        withArguments arguments: Any?,
        eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {

        return FlutterError(
            code: "UNSUPPORTED",
            message: "CPU temperature not available on iOS",
            details: nil
        )
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        return nil
    }
}
