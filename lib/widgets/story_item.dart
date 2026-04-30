import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  const StoryItem({
    super.key,
    required this.username,
    required this.avatarColor,
    required this.hasNewStory,
    required this.imagePath,
  });

  final String username;
  final Color avatarColor;
  final bool hasNewStory;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final borderGradient = hasNewStory
        ? const LinearGradient(
            colors: [
              Color(0xFFFEDA75),
              Color(0xFFFA7E1E),
              Color(0xFFD62976),
              Color(0xFF962FBF),
            ],
          )
        : const LinearGradient(colors: [Color(0xFFD8D8D8), Color(0xFFD8D8D8)]);

    return SizedBox(
      width: 74,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: borderGradient,
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: CircleAvatar(
                radius: 28,
                backgroundColor: avatarColor,
                backgroundImage: imagePath != null
                    ? AssetImage(imagePath!)
                    : null,
                child: imagePath == null
                    ? Text(
                        username.characters.first.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                        ),
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            username,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
