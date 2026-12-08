import 'package:flutter/material.dart';
import 'package:test_task_musconv/feature/home/data/models/song.dart';

class SongsListView extends StatelessWidget {
  final List<Song> songs;
  const SongsListView({
    super.key,
    required this.songs,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        return _SongTile(songs[index]);
      },
    );
  }
}

class _SongTile extends StatelessWidget {
  final Song song;

  const _SongTile(this.song);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        song.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${song.artist} • ${song.album}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(song.duration ?? '00:00'),
    );
  }
}
