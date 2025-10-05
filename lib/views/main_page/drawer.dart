import 'package:flutter/material.dart';
import 'package:fh_1/views/main_page/portrait.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(color: Colors.grey),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Portrait(
                    imagePath: 'assets/song.jpg',
                    size: 90,
                ),
                SizedBox(height: 8),
                Text(
                  'User Name',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 25.0),
            leading: Icon(Icons.person_4_outlined),
            title: Padding(
              padding: const EdgeInsets.only(left: 30),  // add gap here
              child: Text(
                'Profile',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 25.0),
            leading: Icon(Icons.favorite_border),
            title: Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                'Favorite',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 25.0),
            leading: Icon(Icons.settings_outlined),
            title: Padding(
              padding: const EdgeInsets.only(left: 30),  // add gap here// add gap here
              child: Text(
                'Setting',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 25.0),
            leading: Icon(Icons.logout_outlined),
            title: Padding(
              padding: const EdgeInsets.only(left: 30),  // add gap here// add gap here
              child: Text(
                'Logout',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
