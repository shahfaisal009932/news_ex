import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:news_app/UI/app_ui/explore.dart';
import 'package:news_app/UI/app_ui/home.dart';
import 'package:news_app/UI/app_ui/saved.dart';
import 'package:news_app/UI/app_ui/setting.dart';
//import 'package:news_app/data/api_helper.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/view_model/news_view_model.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  NewsViewModel newsViewModel = NewsViewModel();

  int _selectedIndex = 0;

  final List<Widget> _pages = [Home(), Explore(), Saved(), Setting()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 35),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined, size: 30),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border, size: 30),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined, size: 30),
            label: "Setting",
          ),
        ],
      ),
    );
  }
}
