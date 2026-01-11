part of 'play_list_bloc.dart';

abstract class TaskQueueEvent extends Equatable {
  const TaskQueueEvent();

  @override
  List<Object?> get props => [];
}

class InitializeQueue extends TaskQueueEvent {}

class DisposeQueue extends TaskQueueEvent {}

class ReorderTask extends TaskQueueEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderTask(this.oldIndex, this.newIndex);

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class UpdateTask extends TaskQueueEvent {
  final TaskStatus status;
  final AudioItem task;

  const UpdateTask(this.status, this.task);

  @override
  List<Object?> get props => [status, task];
}

class TogglePause extends TaskQueueEvent {}

class RestartAllPlayList extends TaskQueueEvent {}

class CompletedAllPlayList extends TaskQueueEvent {}

class ClearCompletedTasks extends TaskQueueEvent {}

class CpuTemperatureUpdated extends TaskQueueEvent {
  final double temperature;

  const CpuTemperatureUpdated(this.temperature);

  @override
  List<Object?> get props => [temperature];
}
