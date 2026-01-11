import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';

class FractionalIndex {
  static double calculate({
    required List<AudioItem> audioItems,
    required int newIndex,
  }) {
    if (audioItems.isEmpty) {
      return 100.0;
    }

    if (newIndex == 0) {
      return audioItems.first.position / 2;
    }

    if (newIndex >= audioItems.length) {
      return audioItems.last.position + 100;
    }

    final prev = audioItems[newIndex - 1].position;
    final next = audioItems[newIndex].position;

    return (prev + next) / 2;
  }
}
