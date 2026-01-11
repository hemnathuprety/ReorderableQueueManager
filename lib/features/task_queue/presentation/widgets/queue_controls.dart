import 'package:flutter/material.dart';

class QueueControls extends StatelessWidget {
  final bool isPaused;
  final bool isCompleted;
  final VoidCallback onPlayPause;
  final VoidCallback onRestart;
  final VoidCallback onClearCompleted;

  const QueueControls({
    super.key,
    required this.isPaused,
    required this.isCompleted,
    required this.onPlayPause,
    required this.onRestart,
    required this.onClearCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: onPlayPause,
              icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
              label: Text(isPaused ? 'Play' : 'Pause'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isPaused
                    ? const Color(0xFF16A34A)
                    : const Color(0xFFF59E0B),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              backgroundColor: isCompleted? const Color(0xFF2563EB):
              Colors.grey,
            ),
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onClearCompleted,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
            ),
            child: const Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}
