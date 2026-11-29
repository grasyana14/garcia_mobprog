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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3DDD6),
        elevation: 0,
        title: Text(
          _titles[_selectedIndex],
          style: TextStyle(
            color: const Color(0xFF4A2545),
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        // Fixes invisible white icons when using 3+ items
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFF3DDD6),
        selectedItemColor: const Color(0xFF4A2545),
        unselectedItemColor: const Color(0xFF4A2545).withOpacity(0.45),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        // Enhancement 3: Added more BottomNavigationBarItems
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
