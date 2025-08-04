import 'package:flutter/material.dart';
import 'package:libroly/view/screens/home_screen.dart';
import 'my_books_screen.dart';
import 'profile_screen.dart';

class NavigatorScreens extends StatefulWidget {
  const NavigatorScreens({super.key});

  @override
  State<NavigatorScreens> createState() => _NavigatorScreensState();
}

class _NavigatorScreensState extends State<NavigatorScreens> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),        
    MyBooksScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_library_sharp),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'My Books',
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
