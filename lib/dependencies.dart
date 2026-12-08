import 'package:get_it/get_it.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_cubit.dart';

class Dependencies {
  static final _getIt = GetIt.instance;

  static void setupDependencies() {
    _setupCubit();
  }

  static void _setupCubit() {
    _getIt.registerFactory<PlaylistCubit>(() => PlaylistCubit());
  }
}
