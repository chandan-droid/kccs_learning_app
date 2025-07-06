import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kccs_learning_app/screens/tab_pages/explore_tab.dart';
import 'package:kccs_learning_app/screens/tab_pages/home_tab.dart';

import 'main.dart';

class TabLayout extends StatefulWidget {
  const TabLayout({super.key});

  @override
  State<TabLayout> createState() => _TabLayoutState();
}

class _TabLayoutState extends State<TabLayout> {
  int _currentIndex = 0;

  // Define pages for each tab
  final List<Widget> _pages = [
    HomeTabPage(),
    ExploreTabPage(),
    HomeTabPage(),
    HomeTabPage(),
    // MyCoursesPage(),    // Book
    // ProfilePage(),      // Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   automaticallyImplyLeading: false,
      //   title: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: const [
      //       Text("Hello,", style: TextStyle(color: Colors.black, fontSize: 16)),
      //       Text("Khushi Bulsari", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
      //     ],
      //   ),
      //   actions: const [
      //     Icon(Icons.shopping_cart_outlined, color: Colors.black),
      //     SizedBox(width: 16),
      //     Icon(Icons.settings_outlined, color: Colors.black),
      //     SizedBox(width: 16),
      //   ],
      // ),

      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.amber[700],
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Downloads'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}