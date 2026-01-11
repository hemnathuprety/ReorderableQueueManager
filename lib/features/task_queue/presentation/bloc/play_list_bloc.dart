import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/constants/temperature_thresholds.dart';
import 'package:reorderable_queue_manager/core/isolates/task_isolate_manager.dart';
import 'package:reorderable_queue_manager/core/platform/cpu_temperature_channel.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/fractional_index.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/enums/task_status.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/usecases/playlist_delete_all_usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/usecases/playlist_delete_usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/usecases/playlist_insert_usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/usecases/playlist_update_usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/usecases/playlist_usecase.dart';
import 'package:uuid/uuid.dart';

part 'play_list_event.dart';
part 'play_list_state.dart';

@injectable
class TaskQueueBloc extends Bloc<TaskQueueEvent, TaskQueueState> {
  PlaylistUsecase playlistUsecase;
  PlaylistInsertUsecase playlistInsertUsecase;
  PlaylistUpdateUsecase playlistUpdateUsecase;
  PlaylistDeleteAllUsecase playlistDeleteAllUsecase;
  PlaylistDeleteUsecase playlistDeleteUsecase;
  TaskIsolateManager taskManager;

  TaskQueueBloc({
    required this.playlistUsecase,
    required this.playlistInsertUsecase,
    required this.playlistUpdateUsecase,
    required this.playlistDeleteAllUsecase,
    required this.playlistDeleteUsecase,
    required this.taskManager,
  }) : super(TaskQueueState.initial()) {
    on<InitializeQueue>(_onInitialize);
    on<ReorderTask>(_onReorder);
    on<UpdateTask>(_onUpdate);
    on<TogglePause>(_onTogglePause);
    on<RestartAllPlayList>(_onRestartAll);
    on<ClearCompletedTasks>(_onClearCompleted);
    on<CompletedAllPlayList>(_onCompletedAllPlayList);
    on<CpuTemperatureUpdated>(_onTemperatureUpdated);
    on<DisposeQueue>(_onDispose);
  }

  StreamSubscription<double>? cpuTempSubscription;

  final _uuid = const Uuid();

  Future<void> _onInitialize(
    InitializeQueue event,
    Emitter<TaskQueueState> emit,
  ) async {
    try {
      final result = await playlistUsecase.call(NoParams());
      result.fold(
        (Failure failure) {
          final BaseResponseFailure errorMessage =
              failure as BaseResponseFailure;
          log(errorMessage.message);
          insertPlayList(emit);
        },
        (data) {
          if (data?.isEmpty == true) {
            insertPlayList(emit);
          } else {
            emit(state.copyWith(isLoading: false, audioItem: data));
          }
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, audioItem: List.empty()));
    }

    cpuTempSubscription = CpuTemperatureChannel().temperatureStream().listen(
      (temp) => add(CpuTemperatureUpdated(temp)),
      onError: (_) {
        emit(state.copyWith(isTemperatureSupported: false));
      },
    );

    _startIsolate(emit);
  }

  Future<void> insertPlayList(Emitter<TaskQueueState> emit) async {
    final audioList = List.generate(
      20,
      (i) => AudioItem(
        id: _uuid.v4(),
        title: 'Song ${i + 1}',
        position: (i + 1) * 100,
        status: TaskStatus.pending,
      ),
    );

    emit(
      state.copyWith(
        isLoading: false,
        audioItem: audioList,
        isCompleted: false,
      ),
    );

    await playlistInsertUsecase.call(audioList);
  }

  Future<void> _onReorder(
    ReorderTask event,
    Emitter<TaskQueueState> emit,
  ) async {
    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex -= 1;

    final updatedList = List<AudioItem>.from(state.audioItem);
    final movedList = updatedList.removeAt(event.oldIndex);

    final newPosition = FractionalIndex.calculate(
      audioItems: updatedList,
      newIndex: newIndex,
    );

    final updatedMovedList = movedList.copyWith(position: newPosition);

    updatedList.insert(newIndex, updatedMovedList);
    emit(
      state.copyWith(
        audioItem: updatedList,
        dbWriteCount: state.dbWriteCount + 1,
      ),
    );

    await playlistUpdateUsecase.call(updatedMovedList);

    emit(state.copyWith(dbWriteCount: state.dbWriteCount + 1));

    log("number of database write operations ${state.dbWriteCount}");

    taskManager.update(updatedMovedList);
  }

  void _onTemperatureUpdated(
    CpuTemperatureUpdated event,
    Emitter<TaskQueueState> emit,
  ) {
    log("${event.temperature}");

    if (TemperatureThresholds.shouldPause(event.temperature)) {
      if (!state.isPaused) {
        final paused = !state.isPaused;
        emit(state.copyWith(isPaused: paused));
        taskManager.pause();
      }
    } else if (TemperatureThresholds.shouldResume(event.temperature)) {
      if (state.isPaused && !state.isTemperatureSupported) {
        final paused = !state.isPaused;
        emit(state.copyWith(isPaused: paused));
        taskManager.resume();
      }
    }

    emit(state.copyWith(cpuTemperature: event.temperature));
  }

  void _onTogglePause(TogglePause event, Emitter<TaskQueueState> emit) {
    final paused = !state.isPaused;
    log('Pausing: $paused');
    emit(state.copyWith(isPaused: paused));

    if (paused) {
      taskManager.pause();
    } else {
      taskManager.resume();
    }
  }

  Future<void> _onRestartAll(
    RestartAllPlayList event,
    Emitter<TaskQueueState> emit,
  ) async {
    await playlistDeleteAllUsecase.call(NoParams());
    await insertPlayList(emit);
    _restartIsolate(emit);
  }

  void _onClearCompleted(
    ClearCompletedTasks event,
    Emitter<TaskQueueState> emit,
  ) {
    final completed =
        state.audioItem.where((t) => t.status == TaskStatus.completed).toList();

    for (var item in completed) {
      playlistDeleteUsecase.call(item.id);
    }

    final remaining =
        state.audioItem.where((t) => t.status != TaskStatus.completed).toList();

    emit(state.copyWith(audioItem: remaining));
  }

  void _startIsolate(Emitter<TaskQueueState> emit) async {
    await taskManager.start(state.audioItem);

    taskManager.messages.listen(
      (data) async {
        switch (data['cmd']) {
          case 'processing':
            final task = data['data'] as AudioItem;
            final status = TaskStatus.playing;
            add(UpdateTask(status, task));
            break;

          case 'paused':
            final task = data['data'] as AudioItem;
            final status = TaskStatus.paused;
            add(UpdateTask(status, task));
            break;

          case 'completed':
            final task = data['data'] as AudioItem;
            final status = TaskStatus.completed;
            add(UpdateTask(status, task));
            break;

          case 'allCompleted':
            add(CompletedAllPlayList());
            break;
        }
      },
      onDone: () {
        log('Stream is closed!');
      },
    );
  }

  Future<void> _onUpdate(UpdateTask event, Emitter<TaskQueueState> emit) async {
    log('Updating ${event.task.id}');
    final index = state.audioItem.indexWhere((t) => t.id == event.task.id);
    final updatedList = List<AudioItem>.from(state.audioItem);
    final updatedTask = updatedList[index].copyWith(status: event.status);
    updatedList[index] = updatedTask;

    emit(state.copyWith(audioItem: updatedList));

    await playlistUpdateUsecase.call(updatedTask);

    emit(state.copyWith(dbWriteCount: state.dbWriteCount + 1));

    log("number of database write operations ${state.dbWriteCount}");
  }

  Future<void> _restartIsolate(Emitter<TaskQueueState> emit) async {
    _disposeIsolate();
    await Future.delayed(const Duration(seconds: 3));
    await taskManager.start(state.audioItem);
  }

  void _disposeIsolate() {
    taskManager.terminate();
  }

  void _onDispose(DisposeQueue event, Emitter<TaskQueueState> emit) {
    _disposeIsolate();
  }

  @override
  Future<void> close() {
    _disposeIsolate();
    return super.close();
  }

  FutureOr<void> _onCompletedAllPlayList(
    CompletedAllPlayList event,
    Emitter<TaskQueueState> emit,
  ) {
    emit(state.copyWith(isCompleted: true));
  }
}
