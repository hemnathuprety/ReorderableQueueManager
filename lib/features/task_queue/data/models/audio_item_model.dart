import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_fields.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/enums/task_status.dart';

class AudioItemModel extends AudioItem {
  const AudioItemModel({
    required super.id,
    required super.title,
    required super.position,
    required super.status,
  });

  /// Convert DB map → Model
  factory AudioItemModel.fromMap(Map<String, dynamic> map) {
    return AudioItemModel(
      id: map[PlayListFields.id] as String,
      title: map[PlayListFields.title] as String,
      position: map[PlayListFields.position] as double,
      status: TaskStatus.values[map['status'] as int],
    );
  }

  /// Convert Model → DB map
  Map<String, dynamic> toMap() {
    return {
      PlayListFields.id: id,
      PlayListFields.title: title,
      PlayListFields.position: position,
      PlayListFields.status: status.index,
    };
  }

  /// Convert Entity → Model
  factory AudioItemModel.fromEntity(AudioItem audio) {
    return AudioItemModel(
      id: audio.id,
      title: audio.title,
      position: audio.position,
      status: audio.status,
    );
  }
}
