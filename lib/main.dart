import 'package:flutter/material.dart';
import 'package:test_task_musconv/dependencies.dart';
import 'package:test_task_musconv/feature/home/home.dart';

void main() {
  Dependencies.setupDependencies();
  runApp(const TestTaskMuscConv());
}

class TestTaskMuscConv extends StatelessWidget {
  const TestTaskMuscConv({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
