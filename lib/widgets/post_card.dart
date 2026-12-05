import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/constants.dart';
import 'package:garcia_mobprog/screens/detail_screen.dart';
import 'package:garcia_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final String? profileImage;
  final String? avatarImage;
  final int? numOfLikes;
  final bool? hasImage;
  final bool? hasprofileImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.profileImage,
    this.avatarImage,
    this.postImage,
    this.numOfLikes,
    this.hasImage,
    this.hasprofileImage,
  });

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
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    final showAvatar = hasprofileImage ?? true;
    final effectiveAvatar = showAvatar
        ? ((profileImage ?? avatarImage ?? '').trim())
        : '';
    final avatarProvider = _resolveImage(effectiveAvatar);

    final showPostImage = hasImage == true;
    final effectivePostImage = showPostImage ? ((postImage ?? '').trim()) : '';
    final postImageProvider = _resolveImage(effectivePostImage);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes ?? 0,
                imageUrl: effectivePostImage,
                profileImageUrl: effectiveAvatar,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(16),
                    backgroundImage: avatarProvider,
                    onBackgroundImageError: avatarProvider != null
                        ? (_, _) {}
                        : null,
                    child: avatarProvider == null
                        ? const Icon(Icons.person, size: 18)
                        : null,
                  ),
                  SizedBox(width: screenUtilWidth),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: screenUtilFontUserNameSize,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              child: CustomText(
                                text: date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: screenUtilIconSize,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(4)),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              postImageProvider != null
                  ? Padding(
                      padding: EdgeInsets.only(top: ScreenUtil().setHeight(5)),
                      child: Image(
                        image: postImageProvider,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    )
                  : const SizedBox.shrink(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.thumb_up, color: fbPrimary, size: 16),
                      label: CustomText(
                        text: (numOfLikes ?? 0).toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.comment, color: fbDarkPrimary, size: 16),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.redo, color: fbDarkPrimary, size: 16),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.person),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(10),
                      ),
                      alignment: Alignment.centerLeft,
                      constraints: BoxConstraints(
                        minHeight: ScreenUtil().setHeight(25),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(10)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
