import 'package:fh_1/views/main_page/drawer.dart';
import 'package:flutter/material.dart';
import 'package:fh_1/views/Person/profile_page.dart';
import 'package:fh_1/views/category/category_page.dart';
import 'package:fh_1/views/favorite/favorite_page.dart';
import 'package:fh_1/views/home/home_page.dart';

class MainPage extends StatefulWidget {
  static const String routeName = '/MainPage';

  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;
  final _page = [
    HomePage(),
    CategoryPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: index == 0
          ? AppBar(
        actions: [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.notifications),
          SizedBox(width: 12),
        ],
      )
          : null,

      body: _page[index],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: const Color.fromARGB(255, 158, 158, 158),
        selectedItemColor: Colors.red,
        currentIndex: index,
        onTap: (int newindex) {
          setState(() {
            index = newindex;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
