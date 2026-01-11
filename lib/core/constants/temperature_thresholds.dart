/// Centralized CPU temperature thresholds (in Celsius)
/// Used for UI indicators and automatic queue pause/resume logic
class TemperatureThresholds {
  /// Safe temperature (Green)
  static const double t1 = 45.0;

  /// Warning temperature (Yellow)
  static const double t2 = 60.0;

  /// Critical temperature (Red)
  static const double t3 = 70.0;

  /// Returns true if processing should be paused
  static bool shouldPause(double temperature) {
    return temperature >= t3;
  }

  /// Returns true if processing can be safely resumed
  static bool shouldResume(double temperature) {
    return temperature < t2;
  }
}
