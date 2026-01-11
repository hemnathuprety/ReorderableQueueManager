import 'package:flutter/material.dart';
import 'package:reorderable_queue_manager/core/constants/temperature_thresholds.dart';

class TemperatureIndicator extends StatelessWidget {
  final double? temperature;
  final bool isSupported;

  const TemperatureIndicator({
    super.key,
    required this.temperature,
    required this.isSupported,
  });

  @override
  Widget build(BuildContext context) {
    if (!isSupported) {
      return _buildNotSupported(context);
    }

    if (temperature == null) {
      return _buildLoading(context);
    }

    final color = _temperatureColor(temperature!);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(Icons.thermostat, color: color),
          const SizedBox(width: 8),
          Text(
            '${temperature!.toStringAsFixed(1)} °C',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: color),
          ),
          const Spacer(),
          Text(
            _temperatureLabel(temperature!),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotSupported(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text('CPU temperature not supported'),
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Row(
      children: const [
        CircularProgressIndicator(strokeWidth: 2),
        SizedBox(width: 8),
        Text('Reading CPU temperature...'),
      ],
    );
  }

  Color _temperatureColor(double temp) {
    if (temp < TemperatureThresholds.t1) {
      return const Color(0xFF16A34A); // Green
    }
    if (temp < TemperatureThresholds.t2) {
      return const Color(0xFFF59E0B); // Amber
    }
    return const Color(0xFFDC2626); // Red
  }

  String _temperatureLabel(double temp) {
    if (temp < TemperatureThresholds.t1) return 'Safe';
    if (temp < TemperatureThresholds.t2) return 'Warning';
    return 'Critical';
  }
}
