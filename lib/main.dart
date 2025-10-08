import 'package:flutter/material.dart';
import 'package:project1/category.dart';
import 'package:project1/constants/colors.dart';
import 'package:project1/navigationBar.dart';
import 'package:project1/pages/card.dart';
import 'package:project1/pages/home.dart';
import 'package:project1/pages/profile.dart';
import 'package:project1/pages/request.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ví dụ Widget Tree',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _faceIdEnabled = false;
  int _currentIndex = 0;

  final List<BottomNavItem> _navItems = [
    BottomNavItem(icon: Icons.grid_view_rounded, label: 'Home'),
    BottomNavItem(icon: Icons.credit_card, label: 'Card'),
    BottomNavItem(icon: Icons.insert_drive_file_outlined, label: 'Requests'),
    BottomNavItem(icon: Icons.person_outline, label: 'Profile'),
  ];

  final List<Widget> _pages = [
    HomePage(),
    CardPage(),
    RequestsPage(),
    ProfilePage(),
  ];

  void _onNavItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: _pages[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavItemTapped,
        items: _navItems,
      ),
    );
  }
}