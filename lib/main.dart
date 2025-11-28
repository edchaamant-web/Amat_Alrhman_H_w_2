import 'package:flutter/material.dart';

import 'AccontPage.dart';
import 'HomePage.dart';
import 'SearchPage.dart';
import 'SettingsPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyApp> {
  int _boutonindex = 0;
  List<Widget> _pages = [
    Homepage(),
    SearchPage(),
    SettingsPage(),
    AccontPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            _titlepage(_boutonindex),
            style: TextStyle(
              color: Colors.green[900],
              fontWeight: FontWeight.w900,
            ),
          ),
          backgroundColor: Colors.green[300],
        ),

        body: IndexedStack(index: _boutonindex, children: _pages),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _boutonindex,
          onTap: (index) {
            setState(() {
              _boutonindex = index;
            });
          },
          selectedItemColor: Colors.green[800],
          unselectedItemColor: Colors.blueGrey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home Page'),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Searsh Page',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Sitting Page',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.face),
              label: 'Account Page',
            ),
          ],
        ),
      ),
    );
  }

  String _titlepage(int index) {
    switch (index) {
      case 0:
        return 'Home Page';
      case 1:
        return 'Searsh Page';
      case 2:
        return 'Settings Page';
      case 3:
        return 'Account Page';
      default:
        return 'My App Pages';
    }
  }
}
