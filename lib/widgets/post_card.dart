import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.index,
    required this.username,
    required this.location,
    required this.avatarColor,
    required this.mediaColors,
    required this.imagePath,
    required this.likedBy,
    required this.likeCount,
    required this.caption,
    required this.commentsPreview,
    required this.commentCount,
    required this.shareCount,
    required this.timeAgo,
    required this.isLiked,
    required this.isBookmarked,
    required this.onLikeToggle,
    required this.onBookmarkToggle,
    required this.onCommentTap,
    required this.onShareTap,
  });

  final int index;
  final String username;
  final String? location;
  final Color avatarColor;
  final List<Color> mediaColors;
  final String? imagePath;
  final String likedBy;
  final int likeCount;
  final String caption;
  final List<String> commentsPreview;
  final int commentCount;
  final int shareCount;
  final String timeAgo;
  final bool isLiked;
  final bool isBookmarked;
  final VoidCallback onLikeToggle;
  final VoidCallback onBookmarkToggle;
  final VoidCallback onCommentTap;
  final VoidCallback onShareTap;

  @override
  Widget build(BuildContext context) {
    final adjustedLikeCount = isLiked ? likeCount + 1 : likeCount;
    final likesText =
        'Curtido por $likedBy e outras ${_formatCount(adjustedLikeCount)} pessoas';

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: avatarColor,
                  child: Text(
                    username.characters.first.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (location != null)
                        Text(
                          location!,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.black54),
                        ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: 1,
            child: GestureDetector(
              onDoubleTap: onLikeToggle,
              child: imagePath != null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(imagePath!, fit: BoxFit.cover),
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.26),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              'Post ${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: mediaColors,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 22,
                            right: 18,
                            child: Container(
                              width: 84,
                              height: 84,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 24,
                            left: 20,
                            child: Container(
                              width: 132,
                              height: 132,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(36),
                              ),
                            ),
                          ),
                          const Center(
                            child: Icon(
                              Icons.photo_camera_outlined,
                              size: 56,
                              color: Colors.white,
                            ),
                          ),
                          Positioned(
                            right: 16,
                            bottom: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.26),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                'Post ${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
            child: Row(
              children: [
                GestureDetector(
                  key: Key('like_button_$index'),
                  onTap: onLikeToggle,
                  child: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    size: 28,
                    color: isLiked ? const Color(0xFFED4956) : Colors.black,
                  ),
                ),
                const SizedBox(width: 14),
                GestureDetector(
                  onTap: onCommentTap,
                  child: Row(
                    children: [
                      const Icon(Icons.mode_comment_outlined, size: 27),
                      const SizedBox(width: 6),
                      Text(
                        '$commentCount',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                GestureDetector(
                  onTap: onShareTap,
                  child: Row(
                    children: [
                      const Icon(Icons.send_outlined, size: 25),
                      const SizedBox(width: 6),
                      Text(
                        '$shareCount',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  key: Key('bookmark_button_$index'),
                  onTap: onBookmarkToggle,
                  child: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
            child: Text(
              likesText,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text: '$username ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: caption,
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: commentsPreview
                  .map(
                    (comment) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        comment,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.black87),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
            child: Text(
              timeAgo,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                letterSpacing: 0.3,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatCount(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();

  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }

  return buffer.toString();
}
