import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_model.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/playlist_data_repository.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';

@lazySingleton
class PlaylistUpdateUsecase implements UseCase<bool?, AudioItem> {
  final PlaylistDataRepository roadCloserRepo;

  PlaylistUpdateUsecase({required this.roadCloserRepo});

  @override
  Future<Either<Failure, bool?>> call(AudioItem audioItem) async {
    return await roadCloserRepo.updatePlayListItem(
      AudioItemModel.fromEntity(audioItem),
    );
  }
}
