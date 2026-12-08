import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_cubit.dart';
import 'package:test_task_musconv/feature/home/cubit/playlist_state.dart';
import 'package:test_task_musconv/feature/home/widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<PlaylistCubit>(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 60,
        ),
        child: Column(
          children: [
            const PlaylistUrlInput(),
            const SizedBox(height: 30),
            Expanded(
              child: BlocBuilder<PlaylistCubit, PlaylistState>(
                builder: (context, state) {
                  final status = state.status;
                  if (status == PlaylistStatus.failure ||
                      status == PlaylistStatus.initial) {
                    final textMessage = status == PlaylistStatus.failure
                        ? state.errorMessage ?? 'Something went wrong'
                        : 'Enter playlist URL to get the playlist';
                    return MessageTextView(message: textMessage);
                  }
                  if (status == PlaylistStatus.success) {
                    final playlist = state.playlist;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PlaylistHeader(
                          avatar: playlist.avatar,
                          description: playlist.description,
                          name: playlist.name,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Songs',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: SongsListView(
                            songs: playlist.songs,
                          ),
                        ),
                      ],
                    );
                  }
                  return const PlaylistProgressIndicator();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
