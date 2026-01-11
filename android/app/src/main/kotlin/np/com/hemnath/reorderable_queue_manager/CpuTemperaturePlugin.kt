package np.com.hemnath.reorderable_queue_manager

import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import io.flutter.plugin.common.EventChannel

class CpuTemperaturePlugin(
    private val context: Context
) : EventChannel.StreamHandler {

    private var handler: Handler? = null
    private var runnable: Runnable? = null

    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {

        // Thermal APIs are inconsistent across OEMs
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            events.error(
                "UNSUPPORTED",
                "CPU temperature not available",
                null
            )
            return
        }

        val powerManager =
            context.getSystemService(Context.POWER_SERVICE) as PowerManager

        handler = Handler(Looper.getMainLooper())

        runnable = object : Runnable {
            override fun run() {
                val thermalStatus = powerManager.currentThermalStatus

                val temp = when (thermalStatus) {
                    PowerManager.THERMAL_STATUS_NONE -> 35.0
                    PowerManager.THERMAL_STATUS_LIGHT -> 40.0
                    PowerManager.THERMAL_STATUS_MODERATE -> 50.0
                    PowerManager.THERMAL_STATUS_SEVERE -> 65.0
                    PowerManager.THERMAL_STATUS_CRITICAL -> 75.0
                    PowerManager.THERMAL_STATUS_EMERGENCY -> 80.0
                    else -> 45.0
                }

                events.success(temp)
                print("Temperature $temp");
                handler?.postDelayed(this, 2000)
            }
        }

        handler?.post(runnable!!)
    }

    override fun onCancel(arguments: Any?) {
        handler?.removeCallbacks(runnable!!)
        handler = null
        runnable = null
    }
}

