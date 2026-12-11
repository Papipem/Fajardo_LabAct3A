import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'safe_image.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imagePath,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imagePath;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          if (icon != null)
            SizedBox(
              width: ScreenUtil().setWidth(50),
              height: ScreenUtil().setHeight(50),
              child: icon,
            )
          else
            SafeAvatar(
              name: name,
              imageSource: imagePath,
              radius: ScreenUtil().setSp(25),
              backgroundColor: APP_PRIMARY,
            ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  color: APP_DARK_PRIMARY,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: APP_DARK_PRIMARY,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: APP_DARK_PRIMARY,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: APP_DARK_PRIMARY),
        ],
      ),
    );
  }
}

class CustomInformation extends Notification {
  const CustomInformation({
    super.key,
    required super.name,
    required super.post,
    required super.description,
    String? imageUrl,
    super.icon,
  }) : super(imagePath: imageUrl);
}
