enum PlaylistStatus {
  initial,
  loading,
  success,
  failure,
}

class PlaylistState {
  final String url;
  final PlaylistStatus status;
  final String? errorMessage;

  PlaylistState({
    required this.url,
    required this.status,
    this.errorMessage,
  });

  factory PlaylistState.initial() {
    return PlaylistState(
      url: '',
      status: PlaylistStatus.initial,
    );
  }

  PlaylistState copyWith({
    String? url,
    PlaylistStatus? status,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return PlaylistState(
      url: url ?? this.url,
      status: status ?? this.status,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
