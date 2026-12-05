import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/constants.dart';
import 'package:garcia_mobprog/widgets/custom_button.dart';
import 'package:garcia_mobprog/widgets/custom_info.dart';
import 'package:garcia_mobprog/widgets/custom_text.dart';
import 'package:garcia_mobprog/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
                  Container(
                    height: ScreenUtil().setHeight(165),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF522C5D),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/purple_cat.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -ScreenUtil().setSp(42),
                    left: ScreenUtil().setWidth(18),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(44),
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(41),
                            backgroundColor: Colors.grey[200],
                            backgroundImage: const AssetImage(
                              'assets/images/IDPhoto.jpg',
                            ),
                            onBackgroundImageError: (_, _) {},
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(13),
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: ScreenUtil().setSp(14),
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(48)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Grace Garcia',
                      fontSize: ScreenUtil().setSp(16),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(6)),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          CustomText(
                            text: '10k',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          CustomText(
                            text: 'Followers',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(6)),
                          Icon(
                            Icons.circle,
                            size: ScreenUtil().setSp(5),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(6)),
                          CustomText(
                            text: '900',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          CustomText(
                            text: 'Following',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonName: "Follow",
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: CustomButton(
                            buttonName: "Message",
                            onPressed: () {},
                            buttonType: 'outlined',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(14),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(14),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(14),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1450),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Grace Garcia',
          postContent: 'Printing documents is now available!',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          hasImage: false,
          hasprofileImage: true,
          avatarImage: 'assets/images/IDPhoto.jpg',
          profileImage: 'assets/images/IDPhoto.jpg',
        ),
        PostCard(
          userName: 'Grace Garcia',
          postContent: 'I mhEsz jHonG...  #BTS',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          hasImage: true,
          hasprofileImage: true,
          avatarImage: 'assets/images/IDPhoto.jpg',
          postImage: 'assets/images/post1.jpg',
          profileImage: 'assets/images/IDPhoto.jpg',
        ),
        PostCard(
          userName: 'Grace Garcia',
          postContent: 'Mastering the art of interdimensional travel.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          hasImage: true,
          hasprofileImage: true,
          avatarImage: 'assets/images/IDPhoto.jpg',
          postImage: 'assets/images/post2.jpg',
          profileImage: 'assets/images/IDPhoto.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Odan Taekwondo Team',
          description: 'Assistant Coach | Social Media Manager',
          avatarImage: 'assets/images/IDPhoto.jpg',
          hasImage: true,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Bachelor of Science in Information Technology',
          description: 'National University | 2024 -',
          avatarImage: 'assets/images/IDPhoto.jpg',
          hasImage: true,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Watching Movies, Exploring New Things',
          description: 'Also love doing side quests',
          hasImage: true,
          avatarImage: 'assets/images/IDPhoto.jpg',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.purple[50],
          child: Image.asset(
            'assets/images/IDPhoto.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: Colors.grey[300]),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.purple[100],
          child: Image.asset(
            'assets/images/purple_cat.png',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: Colors.grey[300]),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.purple[200],
          child: Image.network(
            'https://picsum.photos/seed/photo21/200/300',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: Colors.grey[300]),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.purple[300],
          child: Image.asset(
            'assets/images/prof1.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: Colors.grey[300]),
          ),
        ),
      ],
    );
  }
}
