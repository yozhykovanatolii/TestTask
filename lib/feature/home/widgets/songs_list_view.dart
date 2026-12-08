import 'package:flutter/material.dart';

class SongsListView extends StatelessWidget {
  const SongsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return const _SongTile();
      },
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile();

  @override
  Widget build(BuildContext context) {
    return const ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        'Love wins all',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        'IU • The Winning',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text('04:31'),
    );
  }
}
