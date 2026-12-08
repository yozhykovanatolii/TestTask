import 'package:flutter/material.dart';
import 'package:test_task_musconv/feature/home/widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 60,
        ),
        child: PlaylistUrlInput(),
      ),
    );
  }
}
