import 'package:garcia_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        NewsfeedCard(
          userName: 'Acey Garcia',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 202434,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof1.jpg',
          profileImage: 'assets/images/profile1.jpg',
        ),
        NewsfeedCard(
          userName: 'Tonio Ortiz',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof2.jpg',
          profileImage: 'assets/images/post1.jpg',
        ),
        NewsfeedCard(
          userName: 'Tanya Ortiz',
          postContent: 'Tara lets, tara tara tara LEts',
          date: 'December 1, 2023',
          numOfLikes: 548546,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof3.jpg',
          profileImage: 'assets/images/post2.jpg',
        ),
        NewsfeedCard(
          userName: 'Israel Esteban',
          postContent: 'Ghosto Khoet! #Ghostbusters',
          date: '5 hours ago',
          numOfLikes: 4846535,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof4.jpg',
          profileImage: 'assets/images/post3.jpg',
        ),
        NewsfeedCard(
          userName: 'Tanya Ortiz',
          postContent: 'Tara lets, tara tara tara LEts',
          date: 'December 1, 2023',
          numOfLikes: 548546,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof3.jpg',
          profileImage: 'assets/images/post2.jpg',
        ),
        NewsfeedCard(
          userName: 'Cardo Dalisay',
          postContent:
              'Sampung season na, buhay pa rin ako. Walang makakapigil!',
          date: '10 mins ago',
          numOfLikes: 999999,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post1.jpg',
          profileImage: 'assets/images/prof1.jpg',
        ),
        NewsfeedCard(
          userName: 'Aling Myrna',
          postContent:
              'Nag-grocery lang naman ako ng asin, bakit naka-cart na yung buong aisle?!',
          date: '25 mins ago',
          numOfLikes: 45210,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post2.jpg',
          profileImage: 'assets/images/prof2.jpg',
        ),
        NewsfeedCard(
          userName: 'Boy Tapang',
          postContent:
              'Akala ko kaya ko, hindi pala. Lord, paki-skip na lang po yung Monday.',
          date: '1 hour ago',
          numOfLikes: 12840,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post3.jpg',
          profileImage: 'assets/images/prof4.jpg',
        ),
        NewsfeedCard(
          userName: 'Marites Dela Cruz',
          postContent:
              'Hindi naman sa nakikialam ako, pero sabi ng kapitbahay natin...',
          date: '2 hours ago',
          numOfLikes: 88320,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post4.jpg',
          profileImage: 'assets/images/prof5.jpg',
        ),
        NewsfeedCard(
          userName: 'Junjun Magsaysay',
          postContent:
              'Sabi ko "5 minutes na lang," pagmulat ko bukas na pala. #PetsaDePeligro',
          date: '3 hours ago',
          numOfLikes: 6420,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post5.jpg',
          profileImage: 'assets/images/prof5.jpg',
        ),
        NewsfeedCard(
          userName: 'Mang Kanor',
          postContent: 'Mainit na kape sa tanghaling tapat kasi matapang tayo.',
          date: '4 hours ago',
          numOfLikes: 3190,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/prof2.jpg',
          profileImage: 'assets/images/prof3.jpg',
        ),
        NewsfeedCard(
          userName: 'Nena Dimagiba',
          postContent:
              'Yung "OTW na ako" pero kakaligo mo pa lang. Classic Pinoy time.',
          date: '5 hours ago',
          numOfLikes: 21500,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post2.jpg',
          profileImage: 'assets/images/prof4.jpg',
        ),
        NewsfeedCard(
          userName: 'Kuya Kim',
          postContent:
              'Ang buhay ay weather-weather lang—ngayon may sahod, bukas wala na.',
          date: '6 hours ago',
          numOfLikes: 53400,
          hasImage: true,
          hasprofileImage: true,
<<<<<<< HEAD
          postImage: 'assets/images/post3.jpg',
=======
          postImage: 'assets/images/prof6.jpg',
>>>>>>> 848c6ecd28341b14c971224c7a8000b7dbd11a5c
          profileImage: 'assets/images/prof4.jpg',
        ),
        NewsfeedCard(
          userName: 'Bebang Batumbakal',
          postContent:
              'Add to cart lang nang add to cart, bahala na si Batman sa checkout.',
          date: '7 hours ago',
          numOfLikes: 19450,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post3.jpg',
          profileImage: 'assets/images/prof2.jpg',
        ),
        NewsfeedCard(
          userName: 'Totoy Bibo',
          postContent:
              'Pag tinanong ng prof kung may tanong: *tumango kahit walang naintindihan*',
          date: '9 hours ago',
          numOfLikes: 74120,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post4.jpg',
          profileImage: 'assets/images/prof3.jpg',
        ),
        NewsfeedCard(
          userName: 'Aling Vicky',
          postContent: 'Inaano ka ba?! Nag-scroll lang naman ako sa newsfeed!',
          date: 'Yesterday at 10:15 PM',
          numOfLikes: 112000,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post1.jpg',
          profileImage: 'assets/images/prof4.jpg',
        ),
        NewsfeedCard(
          userName: 'Dodong Macapagal',
          postContent:
              'Pancit Canton sa hatinggabi: isa kulang, dalawa sobra. Bakit ganun?',
          date: 'Yesterday at 8:05 PM',
          numOfLikes: 38900,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post2.jpg',
          profileImage: 'assets/images/prof1.jpg',
        ),
        NewsfeedCard(
          userName: 'Inday Badiday',
          postContent:
              'Groupmates na "seen" lang sa GC hanggang 11:58 PM ng deadline. Solid!',
          date: 'Yesterday at 4:30 PM',
          numOfLikes: 67800,
<<<<<<< HEAD
          hasImage: false,
          hasprofileImage: true,
          profileImage: 'assets/images/prof2.jpg',
=======
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post3.jpg',
          profileImage: 'assets/images/prof4.jpg',
>>>>>>> 848c6ecd28341b14c971224c7a8000b7dbd11a5c
        ),
        NewsfeedCard(
          userName: 'Pepito Manaloto',
          postContent:
              'Hindi lahat ng mayaman masaya... pero mas okay nang umiyak sa aircon.',
          date: '2 days ago',
          numOfLikes: 95400,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post3.jpg',
          profileImage: 'assets/images/prof3.jpg',
        ),
        NewsfeedCard(
          userName: 'Bonggang Bongbong',
          postContent:
              'Dasurv ko to after mag-compile nang walang red lines sa Flutter!',
          date: '3 days ago',
          numOfLikes: 15670,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/post4.jpg',
          profileImage: 'assets/images/prof4.jpg',
        ),
      ],
    );
  }
}
