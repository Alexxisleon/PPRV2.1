import 'package:flutter/material.dart';

class StoryData {
  const StoryData({
    required this.username,
    required this.avatarColor,
    required this.hasNewStory,
    required this.imagePath,
  });

  final String username;
  final Color avatarColor;
  final bool hasNewStory;
  final String? imagePath;
}

class PostData {
  const PostData({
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
  });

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
}

const List<StoryData> stories = [
  StoryData(
    username: 'cristian.dev',
    avatarColor: Color(0xFFE95950),
    hasNewStory: true,
    imagePath: 'assets/images/indio_story.jpg',
  ),
  StoryData(
    username: 'fabio.ui',
    avatarColor: Color(0xFFFCAF45),
    hasNewStory: true,
    imagePath: 'assets/images/cat_story.jpg',
  ),
  StoryData(
    username: 'utp.mobile',
    avatarColor: Color(0xFF405DE6),
    hasNewStory: false,
    imagePath: 'assets/images/tongue_story.jpg',
  ),
  StoryData(
    username: 'ana.design',
    avatarColor: Color(0xFFC13584),
    hasNewStory: true,
    imagePath: 'assets/images/shrek_story.jpeg',
  ),
  StoryData(
    username: 'leo.photo',
    avatarColor: Color(0xFF833AB4),
    hasNewStory: true,
    imagePath: null,
  ),
  StoryData(
    username: 'dev.julia',
    avatarColor: Color(0xFFFD1D1D),
    hasNewStory: false,
    imagePath: null,
  ),
  StoryData(
    username: 'bruno.code',
    avatarColor: Color(0xFFF56040),
    hasNewStory: true,
    imagePath: null,
  ),
];

const List<PostData> posts = [
  PostData(
    username: 'cristian.dev',
    location: 'Curitiba, PR',
    avatarColor: Color(0xFFE95950),
    mediaColors: [Color(0xFFFFD194), Color(0xFFD1913C)],
    imagePath: 'assets/images/chicken_shoes.jpg',
    likedBy: 'fabio.ui',
    likeCount: 1248,
    caption:
        'Estudando Flutter e refinando cada detalhe desse feed para a disciplina de Desenvolvimento Mobile.',
    commentsPreview: [
      'fabio.ui 🔥🔥 drip chicken 🔥🔥',
      'ana.design Gostei bastante dos espacamentos e da hierarquia visual.',
    ],
    commentCount: 54,
    shareCount: 12,
    timeAgo: 'HA 32 MINUTOS',
  ),
  PostData(
    username: 'utp.mobile',
    location: 'Universidade Tuiuti do Parana',
    avatarColor: Color(0xFF405DE6),
    mediaColors: [Color(0xFF89F7FE), Color(0xFF66A6FF)],
    imagePath: 'assets/images/mario_plate.webp',
    likedBy: 'dev.julia',
    likeCount: 2031,
    caption:
        'Prototipo estatico inspirado no feed principal do Instagram, com foco total em layout responsivo.',
    commentsPreview: [
      'bruno.code hoje fiz coco no banheiro da escola gurizada',
      'leo.photo Os placeholders simulam bem as postagens.',
    ],
    commentCount: 88,
    shareCount: 20,
    timeAgo: 'HA 1 HORA',
  ),
  PostData(
    username: 'john.pork',
    location: 'Ligacao perdida',
    avatarColor: Color(0xFFFCAF45),
    mediaColors: [Color(0xFFFF9A9E), Color(0xFFFAD0C4)],
    imagePath: 'assets/images/john_pork_post.jpg',
    likedBy: 'cristian.dev',
    likeCount: 986,
    caption: 'Quando o John Pork liga, o feed inteiro para pra atender.',
    commentsPreview: [
      'utp.mobile como aceita ?',
      'ana.design O meme ficou perfeito como post.',
    ],
    commentCount: 31,
    shareCount: 9,
    timeAgo: 'HA 3 HORAS',
  ),
];
