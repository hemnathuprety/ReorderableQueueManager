import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reorderable_queue_manager/core/di/injection_container.dart';
import 'package:reorderable_queue_manager/features/task_queue/presentation/bloc/play_list_bloc.dart';
import 'package:reorderable_queue_manager/features/task_queue/presentation/widgets/audio_tile.dart';
import 'package:reorderable_queue_manager/features/task_queue/presentation/widgets/queue_controls.dart';
import 'package:reorderable_queue_manager/features/task_queue/presentation/widgets/temperature_indicator.dart';

class AudioPlayListPage extends StatelessWidget {
  const AudioPlayListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaskQueueBloc>()..add(InitializeQueue()),
      child: const _TaskQueueView(),
    );
  }
}

class _TaskQueueView extends StatefulWidget {
  const _TaskQueueView();

  @override
  State<_TaskQueueView> createState() => _TaskQueueViewState();
}

class _TaskQueueViewState extends State<_TaskQueueView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Play List'), centerTitle: true),
      body: BlocBuilder<TaskQueueBloc, TaskQueueState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Expanded(
                child: ReorderableListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: state.audioItem.length,
                  onReorder: (oldIndex, newIndex) {
                    context.read<TaskQueueBloc>().add(
                      ReorderTask(oldIndex, newIndex),
                    );
                  },
                  itemBuilder: (context, index) {
                    final audioItem = state.audioItem[index];
                    return AudioTile(
                      key: ValueKey(audioItem.id),
                      item: audioItem,
                      index: index,
                    );
                  },
                ),
              ),

              QueueControls(
                isPaused: state.isPaused,
                isCompleted: state.isCompleted,
                onPlayPause: () {
                  context.read<TaskQueueBloc>().add(TogglePause());
                },
                onRestart: () {
                  if (state.isCompleted) {
                    context.read<TaskQueueBloc>().add(RestartAllPlayList());
                  }
                },
                onClearCompleted: () {
                  context.read<TaskQueueBloc>().add(ClearCompletedTasks());
                },
              ),

              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.all(12),
                child: TemperatureIndicator(
                  temperature: state.cpuTemperature,
                  isSupported: state.isTemperatureSupported,
                ),
              ),
              SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}
