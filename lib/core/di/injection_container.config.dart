// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/task_queue/data/repositories/audio_item_helper.dart'
    as _i496;
import '../../features/task_queue/data/repositories/playlist_data_repository.dart'
    as _i139;
import '../../features/task_queue/domain/usecases/playlist_delete_all_usecase.dart'
    as _i748;
import '../../features/task_queue/domain/usecases/playlist_delete_usecase.dart'
    as _i511;
import '../../features/task_queue/domain/usecases/playlist_insert_usecase.dart'
    as _i205;
import '../../features/task_queue/domain/usecases/playlist_update_usecase.dart'
    as _i804;
import '../../features/task_queue/domain/usecases/playlist_usecase.dart'
    as _i1025;
import '../../features/task_queue/presentation/bloc/play_list_bloc.dart'
    as _i786;
import '../isolates/task_isolate_manager.dart' as _i602;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i496.AudioItemHelper>(() => _i496.AudioItemHelper());
    gh.lazySingleton<_i602.TaskIsolateManager>(
      () => _i602.TaskIsolateManager(),
    );
    gh.lazySingleton<_i139.PlaylistDataRepository>(
      () => _i139.PlaylistDataRepositoryImpl(),
    );
    gh.lazySingleton<_i748.PlaylistDeleteAllUsecase>(
      () => _i748.PlaylistDeleteAllUsecase(
        roadCloserRepo: gh<_i139.PlaylistDataRepository>(),
      ),
    );
    gh.lazySingleton<_i511.PlaylistDeleteUsecase>(
      () => _i511.PlaylistDeleteUsecase(
        roadCloserRepo: gh<_i139.PlaylistDataRepository>(),
      ),
    );
    gh.lazySingleton<_i205.PlaylistInsertUsecase>(
      () => _i205.PlaylistInsertUsecase(
        roadCloserRepo: gh<_i139.PlaylistDataRepository>(),
      ),
    );
    gh.lazySingleton<_i804.PlaylistUpdateUsecase>(
      () => _i804.PlaylistUpdateUsecase(
        roadCloserRepo: gh<_i139.PlaylistDataRepository>(),
      ),
    );
    gh.lazySingleton<_i1025.PlaylistUsecase>(
      () => _i1025.PlaylistUsecase(
        roadCloserRepo: gh<_i139.PlaylistDataRepository>(),
      ),
    );
    gh.factory<_i786.TaskQueueBloc>(
      () => _i786.TaskQueueBloc(
        playlistUsecase: gh<_i1025.PlaylistUsecase>(),
        playlistInsertUsecase: gh<_i205.PlaylistInsertUsecase>(),
        playlistUpdateUsecase: gh<_i804.PlaylistUpdateUsecase>(),
        playlistDeleteAllUsecase: gh<_i748.PlaylistDeleteAllUsecase>(),
        playlistDeleteUsecase: gh<_i511.PlaylistDeleteUsecase>(),
        taskManager: gh<_i602.TaskIsolateManager>(),
      ),
    );
    return this;
  }
}
