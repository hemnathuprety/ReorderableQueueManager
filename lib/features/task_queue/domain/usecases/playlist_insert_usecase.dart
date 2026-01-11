import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_model.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/playlist_data_repository.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';

@lazySingleton
class PlaylistInsertUsecase implements UseCase<bool?, List<AudioItem>> {
  final PlaylistDataRepository roadCloserRepo;

  PlaylistInsertUsecase({required this.roadCloserRepo});

  @override
  Future<Either<Failure, bool?>> call(List<AudioItem> audioItems) async {
    var list = audioItems.map((e) {
      return AudioItemModel.fromEntity(e);
    });
    return await roadCloserRepo.savePlayList(list.toList());
  }
}
