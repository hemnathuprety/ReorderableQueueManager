import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reorderable_queue_manager/features/task_queue/presentation/pages/audio_playlist_page.dart';

import 'app/theme.dart';
import 'core/di/injection_container.dart';
import 'core/utils/app_bloc_observer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  Bloc.observer = AppBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Queue Manager App',
      theme: AppTheme.baseTheme(),
      home: const AudioPlayListPage(),
    );
  }
}
