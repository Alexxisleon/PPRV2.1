import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/post_card.dart';
import '../widgets/story_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Set<int> _likedPosts = <int>{};
  final Set<int> _bookmarkedPosts = <int>{};
  int _selectedNavIndex = 0;

  void _toggleLike(int index) {
    setState(() {
      if (_likedPosts.contains(index)) {
        _likedPosts.remove(index);
      } else {
        _likedPosts.add(index);
      }
    });
  }

  void _toggleBookmark(int index) {
    setState(() {
      if (_bookmarkedPosts.contains(index)) {
        _bookmarkedPosts.remove(index);
      } else {
        _bookmarkedPosts.add(index);
      }
    });
  }

  void _showActionMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(),
            const Divider(height: 1),
            Expanded(
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (notification) {
                  notification.disallowIndicator();
                  return true;
                },
                child: ListView(
                  key: const Key('feed_scroll'),
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: [
                    SizedBox(
                      height: 116,
                      child: ListView.separated(
                        key: const Key('stories_list'),
                        physics: const ClampingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final story = stories[index];
                          return StoryItem(
                            username: story.username,
                            avatarColor: story.avatarColor,
                            hasNewStory: story.hasNewStory,
                            imagePath: story.imagePath,
                          );
                        },
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 14),
                        itemCount: stories.length,
                      ),
                    ),
                    const Divider(height: 1),
                    ListView.builder(
                      key: const Key('posts_list'),
                      itemCount: posts.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        return PostCard(
                          index: index,
                          username: post.username,
                          location: post.location,
                          avatarColor: post.avatarColor,
                          mediaColors: post.mediaColors,
                          imagePath: post.imagePath,
                          likedBy: post.likedBy,
                          likeCount: post.likeCount,
                          caption: post.caption,
                          commentsPreview: post.commentsPreview,
                          commentCount: post.commentCount,
                          shareCount: post.shareCount,
                          timeAgo: post.timeAgo,
                          isLiked: _likedPosts.contains(index),
                          isBookmarked: _bookmarkedPosts.contains(index),
                          onLikeToggle: () => _toggleLike(index),
                          onBookmarkToggle: () => _toggleBookmark(index),
                          onCommentTap: () => _showActionMessage(
                            'Abrindo comentarios de ${post.username}',
                          ),
                          onShareTap: () => _showActionMessage(
                            'Compartilhando post de ${post.username}',
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedNavIndex,
        onSelected: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
      ),
    );
  }
}
