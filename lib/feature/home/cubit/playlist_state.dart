import 'package:test_task_musconv/feature/home/data/models/playlist.dart';

enum PlaylistStatus {
  initial,
  loading,
  success,
  failure,
}

class PlaylistState {
  final String url;
  final PlaylistStatus status;
  final Playlist playlist;
  final String? errorMessage;

  PlaylistState({
    required this.url,
    required this.status,
    required this.playlist,
    this.errorMessage,
  });

  factory PlaylistState.initial() {
    return PlaylistState(
      url: '',
      playlist: Playlist.initial(),
      status: PlaylistStatus.initial,
    );
  }

  PlaylistState copyWith({
    String? url,
    PlaylistStatus? status,
    String? errorMessage,
    Playlist? playlist,
    bool clearErrorMessage = false,
  }) {
    return PlaylistState(
      url: url ?? this.url,
      status: status ?? this.status,
      playlist: playlist ?? this.playlist,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
