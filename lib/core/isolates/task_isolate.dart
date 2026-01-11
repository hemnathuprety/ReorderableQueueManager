import 'dart:developer';
import 'dart:isolate';

import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/enums/task_status.dart';

void taskIsolate(SendPort mainSendPort) {
  final receivePort = ReceivePort();

  mainSendPort.send(receivePort.sendPort);

  final List<AudioItem> taskQueue = [];
  bool paused = false;
  bool terminated = false;

  Future<void> processLoop() async {
    while (!terminated) {
      if (paused || taskQueue.isEmpty) {
        log('Processing ${taskQueue.length}');
        await Future.delayed(const Duration(seconds: 3));
        continue;
      }

      int index = taskQueue.indexWhere((t) => t.status == TaskStatus.pending);

      if (index != -1) {
        AudioItem task = taskQueue[index];
        mainSendPort.send({'cmd': 'processing', 'data': task});
        log('Processing: $task');

        // Mock task processing
        await Future.delayed(const Duration(seconds: 3));

        taskQueue[index] = task.copyWith(status: TaskStatus.completed);

        mainSendPort.send({'cmd': 'completed', 'data': task});
      } else {
        log('All tasks completed');
        mainSendPort.send({'cmd': 'allCompleted', 'data': null});
        terminated = true;
      }
    }

    log('Terminating receivePort');

    receivePort.close();
    Isolate.exit();
  }

  receivePort.listen((message) {
    switch (message['cmd']) {
      case 'task':
        taskQueue.addAll(message['data']);
        break;

      case 'update':
        final task = message['data'] as AudioItem;

        final index = taskQueue.indexWhere((t) => t.id == task.id);
        taskQueue[index] = task;

        taskQueue.sort((a, b) => a.position.compareTo(b.position));
        break;

      case 'pause':
        paused = true;
        break;

      case 'resume':
        paused = false;
        break;

      case 'terminate':
        terminated = true;
        break;
    }
  });

  processLoop();
}
