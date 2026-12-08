import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '', // empty = show the person icon
    this.icon, // if given, shown instead of the image
    this.postLabel = 'Posted: ',
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;
  final String postLabel;

  // Left side: custom icon, network image, asset image, or person icon
  Widget _buildLeading() {
    final double size = ScreenUtil().setSp(50);
    final fallback = Icon(Icons.person, size: size);

    Widget content;
    if (icon != null) {
      content = icon!;
    } else if (imageUrl.isEmpty) {
      content = fallback;
    } else {
      final image = imageUrl.startsWith('http')
          ? Image.network(
              imageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            )
          : Image.asset(
              imageUrl,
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
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
