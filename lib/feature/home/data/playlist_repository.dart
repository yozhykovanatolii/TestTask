import 'package:test_task_musconv/feature/home/data/models/playlist.dart';
import 'package:test_task_musconv/feature/home/data/playlist_client.dart';

class PlaylistRepository {
  final PlaylistClient _playlistClient;

  PlaylistRepository(this._playlistClient);

  Future<Playlist> parsePlaylistDataFromUrl(String url) async {
    return await _playlistClient.parsePlaylistUrl(url);
  }
}
