import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/playlist_data_repository.dart';
import 'package:reorderable_queue_manager/features/task_queue/domain/entities/audio_item.dart';

@lazySingleton
class PlaylistUsecase implements UseCase<List<AudioItem>?, NoParams> {
  final PlaylistDataRepository roadCloserRepo;

  PlaylistUsecase({required this.roadCloserRepo});

  @override
  Future<Either<Failure, List<AudioItem>?>> call(NoParams param) async {
    return await roadCloserRepo.getPlayList(param);
  }
}
