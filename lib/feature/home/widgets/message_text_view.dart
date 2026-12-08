import 'package:flutter/material.dart';

class MessageTextView extends StatelessWidget {
  final String message;

  const MessageTextView({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message),
    );
  }
}
