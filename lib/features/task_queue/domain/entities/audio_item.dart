import 'package:reorderable_queue_manager/features/task_queue/domain/enums/task_status.dart';

class AudioItem {
  final String id;
  final String title;
  final double position;
  final TaskStatus status;

  const AudioItem({
    required this.id,
    required this.title,
    required this.position,
    required this.status,

  });

  AudioItem copyWith({
    String? id,
    String? title,
    String? url,
    double? position,
    TaskStatus? status,
  }) {
    return AudioItem(
      id: id ?? this.id,
      title: title ?? this.title,
      position: position ?? this.position,
      status: status ?? this.status,
    );
  }
}
