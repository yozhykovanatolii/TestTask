import 'package:bloc/bloc.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_state.dart';

class PlaylistCubit extends Cubit<PlaylistState> {
  PlaylistCubit() : super(PlaylistState.initial());

  void updateUrl(String url) {
    emit(state.copyWith(url: url));
  }

  Future<void> parsePlaylist() async {
    final url = state.url.trim();

    if (url.isEmpty) return;

    emit(
      state.copyWith(
        status: PlaylistStatus.loading,
      ),
    );
  }
}
