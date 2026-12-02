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
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
          },
          builder: (context, child) {
            return Container(
              color: Colors.grey[200],
              alignment: Alignment.center,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
        );
      },
    );
  }
}
