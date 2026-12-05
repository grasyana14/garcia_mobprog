import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/constants.dart';
import 'package:garcia_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  bool _isNetworkUrl(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  ImageProvider? _resolveImage(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return null;
    return _isNetworkUrl(trimmed) ? NetworkImage(trimmed) : AssetImage(trimmed);
  }

  Widget _buildPostImage() {
    if (widget.imageUrl.trim().isEmpty) return const SizedBox.shrink();
    final provider = _resolveImage(widget.imageUrl)!;
    return Image(
      image: provider,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        height: ScreenUtil().setHeight(240),
        color: Colors.grey[200],
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolveImage(widget.profileImageUrl);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(16),
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(14)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(18),
                    backgroundColor: Colors.grey[200],
                    backgroundImage: avatarProvider,
                    onBackgroundImageError: avatarProvider != null
                        ? (_, _) {}
                        : null,
                    child: avatarProvider == null
                        ? const Icon(Icons.person, color: Colors.black54)
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(height: ScreenUtil().setHeight(2)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: ScreenUtil().setWidth(4)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.more_horiz,
                    color: Colors.grey,
                    size: ScreenUtil().setSp(20),
                  ),
                ],
              ),
            ),
            if (widget.postContent.trim().isNotEmpty) ...[
              SizedBox(height: ScreenUtil().setHeight(12)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(16),
                ),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),
              ),
            ],
            SizedBox(height: ScreenUtil().setHeight(10)),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(10),
                vertical: ScreenUtil().setHeight(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _likes++;
                          _isLiked = true;
                        });
                      },
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: _isLiked ? fbPrimary : Colors.grey[700],
                        size: ScreenUtil().setSp(16),
                      ),
                      label: CustomText(
                        text: _likes == 0 ? 'Like' : '$_likes',
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked
                            ? fbPrimary
                            : (Colors.grey[700] ?? Colors.grey),
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.chat_bubble_outline,
                        color: Colors.grey[700],
                        size: ScreenUtil().setSp(16),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey[700] ?? Colors.grey,
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share_outlined,
                        color: Colors.grey[700],
                        size: ScreenUtil().setSp(16),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey[700] ?? Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
          ],
        ),
      ),
    );
  }
}
