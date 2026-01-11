import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:reorderable_queue_manager/core/utils/failures.dart';
import 'package:reorderable_queue_manager/core/utils/usecase.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/models/audio_item_model.dart';
import 'package:reorderable_queue_manager/features/task_queue/data/repositories/audio_item_helper.dart';

abstract class PlaylistDataRepository {
  Future<Either<Failure, List<AudioItemModel>?>> getPlayList(NoParams params);

  Future<Either<Failure, bool?>> savePlayList(
    List<AudioItemModel> audioItemModel,
  );

  Future<Either<Failure, bool?>> updatePlayListItem(
    AudioItemModel audioItemModel,
  );

  Future<Either<Failure, bool?>> deleteAll(NoParams params);

  Future<Either<Failure, bool?>> delete(String params);
}

@LazySingleton(as: PlaylistDataRepository)
class PlaylistDataRepositoryImpl implements PlaylistDataRepository {
  final AudioItemHelper audioItemHelper = AudioItemHelper();

  @override
  Future<Either<Failure, List<AudioItemModel>?>> getPlayList(
    NoParams params,
  ) async {
    try {
      var list = await audioItemHelper.readAll();
      return right(list);
    } catch (e) {
      log("message $e");
      return Left(BaseResponseFailure(message: 'Unable to get playlist'));
    }
  }

  @override
  Future<Either<Failure, bool?>> savePlayList(audioItemModel) async {
    try {
      await audioItemHelper.insertAudioItems(audioItemModel);
      return right(true);
    } catch (e) {
      log("message $e");
      return Left(BaseResponseFailure(message: 'Unable to insert playlist'));
    }
  }

  @override
  Future<Either<Failure, bool?>> updatePlayListItem(
    AudioItemModel param,
  ) async {
    try {
      await audioItemHelper.update(param);
      return right(true);
    } catch (e) {
      log("message $e");
      return Left(
        BaseResponseFailure(message: 'Unable to update playlist item'),
      );
    }
  }

  @override
  Future<Either<Failure, bool?>> delete(String params) async {
    try {
      await audioItemHelper.delete(params);
      return right(true);
    } catch (e) {
      log("message $e");
      return Left(
        BaseResponseFailure(message: 'Unable to delete playlist item'),
      );
    }
  }

  @override
  Future<Either<Failure, bool?>> deleteAll(NoParams params) async {
    try {
      await audioItemHelper.deleteAll();
      return right(true);
    } catch (e) {
      log("message $e");
      return Left(
        BaseResponseFailure(message: 'Unable to delete playlist item'),
      );
    }
  }
}
