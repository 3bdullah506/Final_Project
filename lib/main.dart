import 'package:flutter/material.dart';
import 'package:myproject/Favorite.dart';
import 'package:myproject/Home.dart';
import 'package:myproject/Login.dart';
import 'package:myproject/Search.dart';

void main() {
  runApp(MyLibraryApp());
}

class MyLibraryApp extends StatefulWidget {
  const MyLibraryApp({super.key});

  @override
  _MyLibraryAppState createState() => _MyLibraryAppState();
}

class _MyLibraryAppState extends State<MyLibraryApp> {
  int _selectedIndex = 0;
 
  final List<Widget> _pages = [
    Home(),
    Search(),
    Login(),
    Favorite(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: const Color.fromARGB(255, 65, 132, 126),
          selectedItemColor: Colors.white,
          unselectedItemColor: const Color.fromARGB(179, 37, 36, 36),
        ),
      ),
      home: Scaffold(
        body: _pages[_selectedIndex],
        bottomNavigationBar: Directionality(
          textDirection: TextDirection.rtl, 
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (index) => setState(() => _selectedIndex = index),
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home), label: 'الرئيسية'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.search), label: 'بحث'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.login), label: 'تسجيل'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.favorite), label: 'مفضلة'),
            ],
          ),
        ),
      ),
    );
  }
}
