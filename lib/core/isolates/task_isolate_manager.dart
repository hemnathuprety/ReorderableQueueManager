import 'dart:async';
import 'dart:developer';
import 'dart:isolate';

import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/isolates/task_isolate.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';

@lazySingleton
class TaskIsolateManager {
  Isolate? _isolate;
  SendPort? _sendPort;
  ReceivePort? _receivePort;
  StreamSubscription? _subscription;

  final streamController = StreamController<dynamic>();

  Stream<dynamic> get messages => streamController.stream;

  Future<void> start(List<AudioItem> tasks) async {
    _receivePort = ReceivePort();

    _subscription = _receivePort!.listen((message) {
      if (message is SendPort) {
        _sendPort = message;
        _sendPort?.send({'cmd': 'task', 'data': tasks});
        return;
      }

      streamController.add(message);
    });

    _isolate = await Isolate.spawn(taskIsolate, _receivePort!.sendPort);
  }

  void update(AudioItem task) {
    _sendPort?.send({'cmd': 'update', 'data': task});
  }

  void pause() {
    log('Pausing');
    _sendPort?.send({'cmd': 'pause'});
  }

  void resume() {
    log('Resuming');
    _sendPort?.send({'cmd': 'resume'});
  }

  Future<void> terminate() async {
    log('Terminating');
    _sendPort?.send({'cmd': 'terminate'});
    await _subscription?.cancel();
    _subscription = null;
    _receivePort?.close();
    _receivePort = null;
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
  }

  void add(List<AudioItem> tasks) {
    _sendPort?.send({'cmd': 'task', 'data': tasks});
  }
}
