import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import '../widgets/safe_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _profileName = 'Cyrus Robles';
  static const _profileImage = 'assets/profile_images/robles.jpg';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: SafeImage(
                      source: '',
                      fallback: ColoredBox(
                        color: Colors.grey[300]!,
                        child: const Icon(
                          Icons.landscape_outlined,
                          size: 72,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SafeAvatar(
                          name: _profileName,
                          imageSource: _profileImage,
                          radius: 50,
                          backgroundColor: APP_LIGHT_PRIMARY,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    const _ProfileStats(),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: APP_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1500),
                child: const TabBarView(
                  children: [_PostsTab(), _AboutTab(), _PhotosTab()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStats extends StatelessWidget {
  const _ProfileStats();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatValue(value: '1.2K', label: 'followers'),
        SizedBox(width: ScreenUtil().setWidth(5)),
        Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
        SizedBox(width: ScreenUtil().setWidth(5)),
        _StatValue(value: '342', label: 'following'),
      ],
    );
  }
}

class _StatValue extends StatelessWidget {
  const _StatValue({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          text: value,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(10)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
          fontWeight: FontWeight.w100,
        ),
      ],
    );
  }
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta!',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: 'assets/profile_images/robles.jpg',
        ),
        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Exploring Flutter and sharing a view from my day.',
          numOfLikes: 128,
          date: 'October 10',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: 'assets/profile_images/robles.jpg',
        ),
        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'A favorite memory from the weekend.',
          numOfLikes: 86,
          date: 'October 9',
          imageUrl: 'assets/post_images/zaito.jpg',
          profileImageUrl: 'assets/profile_images/robles.jpg',
        ),
      ],
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
      children: [
        CustomInformation(
          name: 'Works at',
          post: 'Krusty Krab',
          description: 'Learning, building, and creating every day.',
          icon: Icon(
            Icons.business,
            size: ScreenUtil().setSp(35),
            color: APP_PRIMARY,
          ),
        ),
        CustomInformation(
          name: 'Studied at',
          post: 'National University',
          description: 'BSIT - Mobile and Web Applications',
          icon: Icon(
            Icons.school,
            size: ScreenUtil().setSp(35),
            color: APP_PRIMARY,
          ),
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila, Philippines',
          description: 'Home town',
          icon: Icon(
            Icons.location_on,
            size: ScreenUtil().setSp(35),
            color: APP_PRIMARY,
          ),
        ),
        CustomInformation(
          name: 'Relationship',
          post: 'In a relationship',
          description: 'Since 2001',
          icon: Icon(
            Icons.favorite,
            size: ScreenUtil().setSp(35),
            color: Colors.pink,
          ),
        ),
      ],
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  static const _photos = <String>[
    'assets/post_images/images.jpg',
    'assets/post_images/zaito.jpg',
    'assets/profile_images/robles.jpg',
    'assets/profile_images/MJ.jpg',
    'assets/profile_images/BONGBONG.png',
    'assets/profile_images/badang.jpg',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/237/400/400',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _photos.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SafeImage(source: _photos[index]),
        );
      },
    );
  }
}
