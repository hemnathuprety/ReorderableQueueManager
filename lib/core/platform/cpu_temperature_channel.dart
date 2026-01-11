import 'dart:async';
import 'package:flutter/services.dart';

class CpuTemperatureChannel {
  static const EventChannel _eventChannel =
  EventChannel('np.com.hemnath/cpu_temperature_stream');

  Stream<double> temperatureStream() {
    return _eventChannel.receiveBroadcastStream().map((event) {
      return (event as num).toDouble();
    });
  }
}
