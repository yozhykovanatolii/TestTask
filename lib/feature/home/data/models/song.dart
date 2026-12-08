class Song {
  final String name;
  final String artist;
  final String album;
  String? duration;

  Song({
    required this.name,
    required this.artist,
    required this.album,
    this.duration,
  });
}
