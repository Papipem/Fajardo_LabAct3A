import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const _posts = <_FeedPost>[
    _FeedPost(
      userName: 'Cyrus Robles',
      postContent: 'A little hello to brighten your day. Kamusta?',
      numOfLikes: 124,
      avatarImagePath: 'assets/profile_images/robles.jpg',
      date: 'October 11, 2026',
    ),
    _FeedPost(
      userName: 'Roben Juanatas',
      postContent: 'Kicking off the holiday season with ICpEP-NCR!',
      numOfLikes: 208,
      postImagePath: 'https://picsum.photos/id/1062/800/500',
      avatarImagePath: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
      date: 'December 2, 2026',
      showCommentPlaceholder: false,
    ),
    _FeedPost(
      userName: 'Michael Jackson',
      postContent: 'A little music can make the day brighter.',
      numOfLikes: 37,
      avatarImagePath: 'assets/profile_images/MJ.jpg',
      date: 'December 1, 2026',
    ),
    _FeedPost(
      userName: 'Bongbong Marcos',
      postContent: 'Taking a moment to enjoy the little things.',
      numOfLikes: 86,
      avatarImagePath: 'assets/profile_images/BONGBONG.png',
      date: 'November 30, 2026',
      showCommentPlaceholder: false,
    ),
    _FeedPost(
      userName: 'Badang',
      postContent: 'Good company makes an ordinary day special.',
      numOfLikes: 52,
      avatarImagePath: 'assets/profile_images/badang.jpg',
      date: 'November 29, 2026',
    ),
    _FeedPost(
      userName: 'Kerwin Noha',
      postContent: 'Keep making time for what makes you smile.',
      numOfLikes: 113,
      avatarImagePath: 'assets/profile_images/kerwin.jpg',
      date: 'November 28, 2026',
    ),
    _FeedPost(
      userName: 'Michael Jackson',
      postContent: 'Share kindness and let the good energy travel.',
      numOfLikes: 64,
      postImagePath: 'assets/post_images/zaito.jpg',
      avatarImagePath: 'assets/profile_images/MJ.jpg',
      date: 'November 27, 2026',
      showCommentPlaceholder: false,
    ),
    _FeedPost(
      userName: 'Bongbong Marcos',
      postContent: 'Wishing everyone a peaceful, productive week.',
      numOfLikes: 91,
      avatarImagePath: 'assets/profile_images/BONGBONG.png',
      date: 'November 26, 2026',
    ),
    _FeedPost(
      userName: 'Badang',
      postContent: 'Taking a moment to appreciate the little things.',
      numOfLikes: 143,
      avatarImagePath: 'assets/profile_images/badang.jpg',
      date: 'November 25, 2026',
    ),
    _FeedPost(
      userName: 'Michael Jackson',
      postContent: 'Keep a song in your heart and joy in your day.',
      numOfLikes: 28,
      avatarImagePath: 'assets/profile_images/MJ.jpg',
      date: 'November 24, 2026',
      showCommentPlaceholder: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          postImagePath: post.postImagePath,
          avatarImagePath: post.avatarImagePath,
          date: post.date,
          showCommentPlaceholder: post.showCommentPlaceholder,
        );
      },
    );
  }
}

class _FeedPost {
  const _FeedPost({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.postImagePath,
    this.avatarImagePath,
    this.showCommentPlaceholder = true,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? postImagePath;
  final String? avatarImagePath;
  final bool showCommentPlaceholder;
}
