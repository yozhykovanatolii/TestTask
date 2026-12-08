import 'package:bloc/bloc.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_state.dart';
import 'package:test_task_musconv/feature/home/data/playlist_repository.dart';
import 'package:test_task_musconv/feature/home/exceptions/data_not_found_exception.dart';

class PlaylistCubit extends Cubit<PlaylistState> {
  final PlaylistRepository _playlistRepository;

  PlaylistCubit(this._playlistRepository) : super(PlaylistState.initial());

  void updateUrl(String url) {
    emit(state.copyWith(url: url));
  }

  Future<void> parsePlaylist() async {
    final url = state.url.trim();
    if (url.isEmpty) return;
    emit(
      state.copyWith(
        status: PlaylistStatus.loading,
        clearErrorMessage: true,
      ),
    );
    try {
      final playlist = await _playlistRepository.parsePlaylistDataFromUrl(url);
      emit(
        state.copyWith(
          status: PlaylistStatus.success,
          playlist: playlist,
        ),
      );
    } on DataNotFoundException catch (exception) {
      emit(
        state.copyWith(
          status: PlaylistStatus.failure,
          errorMessage: exception.errorMessage,
        ),
      );
    }
  }
}
