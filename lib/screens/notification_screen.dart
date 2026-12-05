import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';

class NotificationItem {
  final String name;
  final String description;
  final String post;
  final String? profileImage;
  final String imageUrl;
  final String date;
  final int numOfLikes;

  const NotificationItem({
    required this.name,
    required this.description,
    required this.post,
    this.profileImage,
    this.imageUrl = '',
    this.date = 'Just now',
    this.numOfLikes = 0,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationItem> _notifications = const [
    NotificationItem(
      name: 'Jose Mari Chan',
      description: 'peeped: "Whenever I see girls and boys..."',
      post: 'September 1 na naman, nag-defrost na siya!',
      profileImage: 'assets/images/prof1.jpg',
      imageUrl: 'assets/images/post1.jpg',
      date: 'September 1, 2026',
      numOfLikes: 14200,
    ),
    NotificationItem(
      name: 'Tita Baby',
      description: 'commented: "Tumaba ka yata? Eto aguinaldo"',
      post: 'Reunion survival guide sa December 25',
      profileImage: 'https://picsum.photos/seed/tita_baby/100',
      imageUrl: 'https://picsum.photos/seed/reunion_post/600/400',
      date: '2 hours ago',
      numOfLikes: 320,
    ),
    NotificationItem(
      name: 'Ninong Rey',
      description: 'reacted to your post: "Seen 12:00 AM"',
      post: 'Ninong, magpapakita ka ba ngayong Pasko?',
      profileImage: '',
      imageUrl: 'assets/images/post2.jpg',
      date: '3 hours ago',
      numOfLikes: 85,
    ),
    NotificationItem(
      name: 'Keckoy & Kikay',
      description: 'shared: "Ninong, GCash na lang daw sabi ni Mama"',
      post: 'Bawal magtago ngayong Christmas!',
      profileImage: 'assets/images/prof2.jpg',
      imageUrl: 'assets/images/post3.jpg',
      date: '4 hours ago',
      numOfLikes: 540,
    ),
    NotificationItem(
      name: 'Graham Float',
      description: 'liked: "Pambansang dessert ng Noche Buena"',
      post: '1 week pa sa ref bago kainin',
      profileImage: 'https://picsum.photos/seed/graham/100',
      imageUrl: 'https://picsum.photos/seed/graham_post/600/400',
      date: '5 hours ago',
      numOfLikes: 1920,
    ),
    NotificationItem(
      name: 'Fruit Salad',
      description: 'commented: "Bakit may pasas na naman?! "',
      post: 'Controversial Noche Buena dish tier list',
      profileImage: 'assets/images/prof3.jpg',
      imageUrl: 'assets/images/post4.jpg',
      date: '6 hours ago',
      numOfLikes: 760,
    ),
    NotificationItem(
      name: 'Bihon & Spaghetti',
      description: 'reacted: "Unli reheat hanggang New Year"',
      post: 'Day 5 ng Noche Buena leftovers',
      profileImage: 'assets/images/prof4.jpg',
      imageUrl: 'assets/images/post5.jpg',
      date: '7 hours ago',
      numOfLikes: 410,
    ),
    NotificationItem(
      name: 'Manong Magtataho',
      description: 'liked: "Simbang Gabi starter pack sa umaga"',
      post: 'Kumpleto na ba ang 9 na Simbang Gabi mo?',
      profileImage: 'https://picsum.photos/seed/taho/100',
      imageUrl: 'https://picsum.photos/seed/taho_post/600/400',
      date: '8 hours ago',
      numOfLikes: 980,
    ),
    NotificationItem(
      name: 'Celestial Santa',
      description: 'commented: "Pila na sa labas ng simbahan!"',
      post: 'Best part pagkatapos ng Simbang Gabi',
      profileImage: 'assets/images/prof5.jpg',
      imageUrl: 'assets/images/post1.jpg',
      date: '9 hours ago',
      numOfLikes: 615,
    ),
    NotificationItem(
      name: 'Tito Boy',
      description: 'shared: "Christmas wish: lights on or off?"',
      post: 'Christmas party hot seat questions',
      profileImage: '',
      imageUrl: 'https://picsum.photos/seed/tito_boy_post/600/400',
      date: '10 hours ago',
      numOfLikes: 1120,
    ),
    NotificationItem(
      name: 'Bossing',
      description: 'reacted: "13th month pay entered the chat"',
      post: 'Bago pa dumating, ubos na sa Shopee/Lazada',
      profileImage: 'assets/images/prof1.jpg',
      imageUrl: 'assets/images/post2.jpg',
      date: 'Yesterday at 6:30 PM',
      numOfLikes: 2340,
    ),
    NotificationItem(
      name: 'Santa Claus',
      description: 'commented: "Parcel niyo po pang-Exchange Gift"',
      post: 'Something soft, something hard, something useful',
      profileImage: 'https://picsum.photos/seed/rider/100',
      imageUrl: 'https://picsum.photos/seed/santa_post/600/400',
      date: 'Yesterday at 4:15 PM',
      numOfLikes: 480,
    ),
    NotificationItem(
      name: 'Kween Marites',
      description: 'reacted: "Sa may bahay... Patawad!"',
      post: 'Tansan tambourine concert sa tapat ng gate',
      profileImage: 'assets/images/prof2.jpg',
      imageUrl: 'assets/images/post3.jpg',
      date: 'Yesterday at 2:00 PM',
      numOfLikes: 890,
    ),
    NotificationItem(
      name: 'Mariah Carey',
      description: 'liked: "All I Want For Christmas Is You"',
      post: 'Ka-duet ni Jose Mari Chan sa mall playlist',
      profileImage: 'https://picsum.photos/seed/mariah/100',
      imageUrl: 'https://picsum.photos/seed/mariah_post/600/400',
      date: 'Yesterday at 11:20 AM',
      numOfLikes: 5600,
    ),
    NotificationItem(
      name: 'Kuya Kim',
      description: 'commented: "Malamig na ang simoy ng hangin"',
      post: 'Bakit biglang gumiginaw tuwing Disyembre?',
      profileImage: 'assets/images/prof3.jpg',
      imageUrl: 'assets/images/post4.jpg',
      date: '2 days ago',
      numOfLikes: 1340,
    ),
    NotificationItem(
      name: 'Tita Marites',
      description: 'tagged you: "May jowa ka na ba? Dalhin mo"',
      post: 'Annual family reunion interrogation',
      profileImage: 'assets/images/prof4.jpg',
      imageUrl: 'assets/images/post5.jpg',
      date: '2 days ago',
      numOfLikes: 725,
    ),
    NotificationItem(
      name: 'Sharon Cuneta',
      description: 'reacted: "Unang nauubos sa handaan!"',
      post: 'Nagbabalot ng shanghai para sa Christmas Eve',
      profileImage: 'assets/images/prof5.jpg',
      imageUrl: 'assets/images/post1.jpg',
      date: '3 days ago',
      numOfLikes: 3100,
    ),
    NotificationItem(
      name: 'Monito Monita',
      description: 'commented: "Wishlist: GCash lang, walang mug"',
      post: 'Office Christmas party exchange gift rules',
      profileImage: '',
      imageUrl: 'assets/images/post2.jpg',
      date: '3 days ago',
      numOfLikes: 295,
    ),
    NotificationItem(
      name: 'EDSA Traffic',
      description: 'shared: "Christmas rush: 3 hours pauwi"',
      post: 'Sweldo + Friday + Christmas sale combo',
      profileImage: 'https://picsum.photos/seed/edsa/100',
      imageUrl: 'https://picsum.photos/seed/edsa_post/600/400',
      date: '4 days ago',
      numOfLikes: 4210,
    ),
    NotificationItem(
      name: 'Kween Yasmin',
      description: 'liked: "Merry Christmas, esophagus"',
      post: '20 Pinoy Christmas notifications completed!',
      profileImage: 'assets/images/prof1.jpg',
      imageUrl: 'assets/images/IDPhoto.jpg',
      date: '5 days ago',
      numOfLikes: 8800,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item.name,
            post: item.post,
            description: item.description,
            avatarImage: item.profileImage,
            imageUrl: item.imageUrl,
            date: item.date,
            numOfLikes: item.numOfLikes,
            hasImage: item.imageUrl.isNotEmpty,
          );
        },
      ),
    );
  }
}
