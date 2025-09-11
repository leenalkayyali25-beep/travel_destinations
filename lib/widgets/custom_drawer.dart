import 'package:flutter/material.dart';
import 'package:travel_destinations/pages/favorites_page.dart';
import 'package:travel_destinations/pages/home_page.dart';
import '../pages/home_page.dart';
import '../pages/favorites_page.dart';
import '../pages/profile_page.dart';

import '../utils/colors.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: customColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: customColor),
            child: Text("Travel Explorer",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold
              ),
            ),
          ),
          ListTile(
              leading: Icon(Icons.home, color: Colors.white,),
              title: Text("Home", style: TextStyle(color: Colors.white),),
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage())
                );
              }
          ),
          ListTile(
              leading: Icon(Icons.favorite, color: Colors.white,),
              title: Text("Favorites", style: TextStyle(color: Colors.white),),
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => FavoritesPage())
                );
              }
          ),
          ListTile(
              leading: Icon(Icons.person, color: Colors.white,),
              title: Text("Profile", style: TextStyle(color: Colors.white),),
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage())
                );
              }
          ),
        ],
      ),
    );
  }
}
