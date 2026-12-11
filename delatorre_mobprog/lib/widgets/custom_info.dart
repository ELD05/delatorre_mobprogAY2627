import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon,
    this.profileImageUrl = '',
    this.imageUrl = '',
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
    this.postLabel = 'Posted: ',
  });

  final String name;
  final String post;
  final String description;
  final Widget? icon;
  final String profileImageUrl;
  final String imageUrl;
  final String date;
  final int numOfLikes;
  final bool atProfile;
  final String postLabel;

  Widget _buildLeading() {
    final double size = ScreenUtil().setSp(50);
    final fallback = Icon(Icons.person, size: size);

    Widget content;
    if (icon != null) {
      content = icon!;
    } else if (profileImageUrl.isEmpty) {
      content = fallback;
    } else {
      final image = profileImageUrl.startsWith('http')
          ? Image.network(
              profileImageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            )
          : Image.asset(
              profileImageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            );
      content = ClipRRect(borderRadius: BorderRadius.circular(8), child: image);
    }

    return SizedBox(
      width: size,
      child: Center(child: content),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: atProfile
            ? null
            : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      numOfLikes: numOfLikes,
                      date: date,
                      imageUrl: imageUrl,
                      profileImageUrl: profileImageUrl,
                    ),
                  ),
                );
              },
        child: Row(
          children: [
            _buildLeading(),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: '$postLabel$post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                if (date.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
                  ),
                ],
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
