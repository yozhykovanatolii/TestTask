import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_cubit.dart';

class PlaylistUrlInput extends StatelessWidget {
  const PlaylistUrlInput({super.key});

  @override
  Widget build(BuildContext context) {
    final playlistCubit = context.read<PlaylistCubit>();

    return TextField(
      keyboardType: TextInputType.url,
      textInputAction: TextInputAction.done,
      onChanged: playlistCubit.updateUrl,
      onSubmitted: (_) => playlistCubit.parsePlaylist(),
      decoration: InputDecoration(
        hintText: 'Enter playlist URL',
        prefixIcon: const Icon(Icons.link),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
