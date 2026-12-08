import 'song.dart';

class Playlist {
  final String name;
  final String? avatar;
  final String? description;
  final List<Song> songs;

  Playlist({
    required this.name,
    this.avatar,
    this.description,
    required this.songs,
  });

  factory Playlist.initial() {
    return Playlist(name: '', songs: []);
  }
}
