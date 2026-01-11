import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/playlist_data_repository.dart';

@lazySingleton
class PlaylistDeleteAllUsecase implements UseCase<bool?, NoParams> {
  final PlaylistDataRepository roadCloserRepo;

  PlaylistDeleteAllUsecase({required this.roadCloserRepo});

  @override
  Future<Either<Failure, bool?>> call(NoParams param) async {
    return await roadCloserRepo.deleteAll(param);
  }
}
