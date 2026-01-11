import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Observes and logs changes and errors in BLoCs (Business Logic Components).
/// Extend this class to customize the behavior for logging and error reporting.
class AppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, error, stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}
