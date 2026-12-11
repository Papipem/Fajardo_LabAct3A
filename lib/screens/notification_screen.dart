import '../widgets/custom_info.dart' as notif;

import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = <_NotificationItem>[
    _NotificationItem(
      name: 'Cyrus Robles',
      post: 'Post 1',
      description: 'liked your photo - 2 min ago',
      imagePath: 'assets/profile_images/robles.jpg',
    ),
    _NotificationItem(
      name: 'Roben Juanatas',
      post: 'Post 2',
      description: 'commented on your post - 8 min ago',
      imagePath: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    ),
    _NotificationItem(
      name: 'Badang',
      post: 'Post 3',
      description: 'started following you - 15 min ago',
      imagePath: 'assets/profile_images/badang.jpg',
    ),
    _NotificationItem(
      name: 'Kerwin Noha',
      post: 'Post 4',
      description: 'liked your post - 30 min ago',
      imagePath: 'assets/profile_images/kerwin.jpg',
    ),
    _NotificationItem(
      name: 'Michael Jackson',
      post: 'Post 5',
      description: 'mentioned you in a comment - 1 hr ago',
      imagePath: 'assets/profile_images/MJ.jpg',
    ),
    _NotificationItem(
      name: 'Bongbong Marcos',
      post: 'Post 6',
      description: 'shared your post - 2 hr ago',
      imagePath: 'assets/profile_images/BONGBONG.png',
    ),
    _NotificationItem(
      name: 'Cyrus Robles',
      post: 'Post 7',
      description: 'liked your photo - 3 hr ago',
      imagePath: 'assets/profile_images/robles.jpg',
    ),
    _NotificationItem(
      name: 'Roben Juanatas',
      post: 'Post 8',
      description: 'commented: Looking great! - 4 hr ago',
      imagePath: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    ),
    _NotificationItem(
      name: 'Badang',
      post: 'Post 9',
      description: 'started following you - 5 hr ago',
      imagePath: 'assets/profile_images/badang.jpg',
    ),
    _NotificationItem(
      name: 'Kerwin Noha',
      post: 'Post 10',
      description: 'liked your post - 6 hr ago',
      imagePath: 'assets/profile_images/kerwin.jpg',
    ),
    _NotificationItem(
      name: 'Michael Jackson',
      post: 'Post 11',
      description: 'commented on your photo - 8 hr ago',
      imagePath: 'assets/profile_images/MJ.jpg',
    ),
    _NotificationItem(
      name: 'Bongbong Marcos',
      post: 'Post 12',
      description: 'mentioned you in a post - 10 hr ago',
      imagePath: 'assets/profile_images/BONGBONG.png',
    ),
    _NotificationItem(
      name: 'Cyrus Robles',
      post: 'Post 13',
      description: 'shared your photo - 12 hr ago',
      imagePath: 'assets/profile_images/robles.jpg',
    ),
    _NotificationItem(
      name: 'Roben Juanatas',
      post: 'Post 14',
      description: 'liked your photo - 1 day ago',
      imagePath: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    ),
    _NotificationItem(
      name: 'Badang',
      post: 'Post 15',
      description: 'started following you - 1 day ago',
      imagePath: 'assets/profile_images/badang.jpg',
    ),
    _NotificationItem(
      name: 'Kerwin Noha',
      post: 'Post 16',
      description: 'commented on your post - 1 day ago',
      imagePath: 'assets/profile_images/kerwin.jpg',
    ),
    _NotificationItem(
      name: 'Michael Jackson',
      post: 'Post 17',
      description: 'liked your post - 2 days ago',
      imagePath: 'assets/profile_images/MJ.jpg',
    ),
    _NotificationItem(
      name: 'Bongbong Marcos',
      post: 'Post 18',
      description: 'mentioned you in a comment - 2 days ago',
      imagePath: 'assets/profile_images/BONGBONG.png',
    ),
    _NotificationItem(
      name: 'Cyrus Robles',
      post: 'Post 19',
      description: 'shared your post - 3 days ago',
      imagePath: 'assets/profile_images/robles.jpg',
    ),
    _NotificationItem(
      name: 'Roben Juanatas',
      post: 'Post 20',
      description: 'liked your photo - 3 days ago',
      imagePath: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return notif.Notification(
          name: notification.name,
          post: notification.post,
          description: notification.description,
          imagePath: notification.imagePath,
        );
      },
    );
  }
}

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.imagePath,
  });

  final String name;
  final String post;
  final String description;
  final String? imagePath;
}
