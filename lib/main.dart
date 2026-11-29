import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:garcia_mobprog/screens/home_screen.dart';
import 'package:garcia_mobprog/screens/newsfeed_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color brandPurple = Color(0xFF6A1B9A);

    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
<<<<<<< HEAD
          title: "Fishbowk",
          theme: ThemeData(
            primaryColor: brandPurple,
            scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
            colorScheme: const ColorScheme(
              brightness: Brightness.light,
              primary: Color(0xFF522C5D),
              onPrimary: Color(0xFFFFE3D8),
              secondary: Color(0xFF845162),
              onSecondary: Color(0xFFFFE3D8),
              error: Colors.redAccent,
              onError: Colors.white,
              surface: Color(0xFFFFE3D8),
              onSurface: Color(0xFF150016),
            ),
        ),
=======
          title: "Facebook",
>>>>>>> 848c6ecd28341b14c971224c7a8000b7dbd11a5c
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
