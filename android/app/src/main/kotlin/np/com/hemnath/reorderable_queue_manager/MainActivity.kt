package np.com.hemnath.reorderable_queue_manager

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.EventChannel

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        EventChannel(
            flutterEngine?.dartExecutor?.binaryMessenger,
            "np.com.hemnath/cpu_temperature_stream"
        ).setStreamHandler(CpuTemperaturePlugin(this))
    }
}
