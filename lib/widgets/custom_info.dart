import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/screens/detail_screen.dart';
import 'package:garcia_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
    this.hasImage = false,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  final bool hasImage;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  ImageProvider? _resolveImage(String? path) {
    final trimmed = path?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return NetworkImage(trimmed);
    }
    return AssetImage(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolveImage(avatarImage);
    final effectiveImageUrl = hasImage ? imageUrl.trim() : '';

    return InkWell(
      onTap: () {
        if (atProfiles) {
          debugPrint('Navigating to profile of $name');
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: post,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: effectiveImageUrl,
                profileImageUrl: (avatarImage ?? '').trim(),
              ),
            ),
          );
        }
      },
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(18),
              backgroundColor: Colors.grey[200],
              backgroundImage: avatarProvider,
              onBackgroundImageError: avatarProvider != null ? (_, _) {} : null,
              child: avatarProvider == null ? icon : null,
            ),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Post: $post',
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
            ),
            SizedBox(width: ScreenUtil().setSp(8)),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
