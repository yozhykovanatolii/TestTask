import 'package:flutter/material.dart';

class PlaylistHeader extends StatelessWidget {
  final String name;
  final String? avatar;
  final String? description;

  const PlaylistHeader({
    super.key,
    required this.avatar,
    required this.description,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            avatar ?? 'https://picsum.photos/300',
            width: 110,
            height: 110,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) {
              return Container(
                width: 110,
                height: 110,
                color: Colors.grey.shade300,
                child: const Icon(
                  Icons.music_note,
                  size: 40,
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                description ?? 'Unknown',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
