import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/widgets/notification_widget.dart';

class NotificationItem {
  final String name;
  final String description;
  final String post;

  const NotificationItem({
    required this.name,
    required this.description,
    required this.post,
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
    ),
    NotificationItem(
      name: 'Tita Baby',
      description: 'commented: "Tumaba ka yata? Eto aguinaldo"',
      post: 'Reunion survival guide sa December 25',
    ),
    NotificationItem(
      name: 'Ninong Rey',
      description: 'reacted to your post: "Seen 12:00 AM"',
      post: 'Ninong, magpapakita ka ba ngayong Pasko?',
    ),
    NotificationItem(
      name: 'Inaanak Mo',
      description: 'shared: "Ninong, GCash na lang daw sabi ni Mama"',
      post: 'Bawal magtago ngayong Christmas!',
    ),
    NotificationItem(
      name: 'Graham Float',
      description: 'liked: "Pambansang dessert ng Noche Buena"',
      post: '1 week pa sa ref bago kainin',
    ),
    NotificationItem(
      name: 'Fruit Salad',
      description: 'commented: "Bakit may pasas na naman?! "',
      post: 'Controversial Noche Buena dish tier list',
    ),
    NotificationItem(
      name: 'Bihon & Spaghetti',
      description: 'reacted: "Unli reheat hanggang New Year"',
      post: 'Day 5 ng Noche Buena leftovers',
    ),
    NotificationItem(
      name: 'Manong Magtataho',
      description: 'liked: "Simbang Gabi starter pack sa umaga"',
      post: 'Kumpleto na ba ang 9 na Simbang Gabi mo?',
    ),
    NotificationItem(
      name: 'Puto Bumbong & Bibingka',
      description: 'commented: "Pila na sa labas ng simbahan!"',
      post: 'Best part pagkatapos ng Simbang Gabi',
    ),
    NotificationItem(
      name: 'Tito Boy',
      description: 'shared: "Christmas wish: lights on or off?"',
      post: 'Christmas party hot seat questions',
    ),
    NotificationItem(
      name: 'HR Department',
      description: 'reacted: "13th month pay entered the chat"',
      post: 'Bago pa dumating, ubos na sa Shopee/Lazada',
    ),
    NotificationItem(
      name: 'Shopee / Lazada Rider',
      description: 'commented: "Parcel niyo po pang-Exchange Gift"',
      post: 'Something soft, something hard, something useful',
    ),
    NotificationItem(
      name: 'Mga Batang Nangangaroling',
      description: 'reacted: "Sa may bahay... Patawad!"',
      post: 'Tansan tambourine concert sa tapat ng gate',
    ),
    NotificationItem(
      name: 'Mariah Carey',
      description: 'liked: "All I Want For Christmas Is You"',
      post: 'Ka-duet ni Jose Mari Chan sa mall playlist',
    ),
    NotificationItem(
      name: 'Kuya Kim',
      description: 'commented: "Malamig na ang simoy ng hangin"',
      post: 'Bakit biglang gumiginaw tuwing Disyembre?',
    ),
    NotificationItem(
      name: 'Tita Marites',
      description: 'tagged you: "May jowa ka na ba? Dalhin mo"',
      post: 'Annual family reunion interrogation',
    ),
    NotificationItem(
      name: 'Lumpia Shanghai',
      description: 'reacted: "Unang nauubos sa handaan!"',
      post: 'Nagbabalot ng shanghai para sa Christmas Eve',
    ),
    NotificationItem(
      name: 'Monito Monita',
      description: 'commented: "Wishlist: GCash lang, walang mug"',
      post: 'Office Christmas party exchange gift rules',
    ),
    NotificationItem(
      name: 'EDSA Traffic',
      description: 'shared: "Christmas rush: 3 hours pauwi"',
      post: 'Sweldo + Friday + Christmas sale combo',
    ),
    NotificationItem(
      name: 'Kween Yasmin',
      description: 'liked: "Merry Christmas, esophagus"',
      post: '20 Pinoy Christmas notifications completed!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationWidget(
            description: item.description,
            name: item.name,
            post: item.post,
          );
        },
      ),
    );
  }
}
