import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/playlist_data_repository.dart';

@lazySingleton
class PlaylistDeleteUsecase implements UseCase<bool?, String> {
  final PlaylistDataRepository roadCloserRepo;

  PlaylistDeleteUsecase({required this.roadCloserRepo});

  @override
  Future<Either<Failure, bool?>> call(String id) async {
    return await roadCloserRepo.delete(id);
  }
}
