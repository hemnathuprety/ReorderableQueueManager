part of 'play_list_bloc.dart';

class TaskQueueState extends Equatable {
  final bool isLoading;
  final List<AudioItem> audioItem;
  final bool isPaused;
  final double? cpuTemperature;
  final bool isCompleted;
  final bool isTemperatureSupported;
  final int dbWriteCount;

  const TaskQueueState({
    required this.isLoading,
    required this.audioItem,
    required this.isPaused,
    required this.isCompleted,
    required this.cpuTemperature,
    required this.isTemperatureSupported,
    required this.dbWriteCount,
  });

  factory TaskQueueState.initial() {
    return const TaskQueueState(
      isLoading: true,
      audioItem: [],
      isPaused: false,
      isCompleted: false,
      cpuTemperature: null,
      isTemperatureSupported: true,
      dbWriteCount: 0,
    );
  }

  TaskQueueState copyWith({
    bool? isLoading,
    List<AudioItem>? audioItem,
    bool? isPaused,
    bool? isCompleted,
    double? cpuTemperature,
    bool? isTemperatureSupported,
    int? dbWriteCount,
  }) {
    return TaskQueueState(
      isLoading: isLoading ?? this.isLoading,
      audioItem: audioItem ?? this.audioItem,
      isPaused: isPaused ?? this.isPaused,
      isCompleted: isCompleted ?? this.isCompleted,
      cpuTemperature: cpuTemperature ?? this.cpuTemperature,
      isTemperatureSupported:
          isTemperatureSupported ?? this.isTemperatureSupported,
      dbWriteCount: dbWriteCount ?? this.dbWriteCount,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    audioItem,
    isPaused,
    isCompleted,
    cpuTemperature,
    isTemperatureSupported,
    dbWriteCount,
  ];
}
