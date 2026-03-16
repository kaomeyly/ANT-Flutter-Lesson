import 'package:flashy_tab_bar2/flashy_tab_bar2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/ButtonNagavition/appbar_ex.dart';
import 'package:flutter_application_1/screens/ButtonNagavition/screen_1.dart';
import 'package:flutter_application_1/screens/ButtonNagavition/screen_2.dart';
import 'package:flutter_application_1/screens/ButtonNagavition/screen_3.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> screens = [
    AppbarEx(),
    Screen1(),
    Screen2(),
    Screen3(),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: FlashyTabBar(
        selectedIndex: currentIndex,
        showElevation: true,
        onItemSelected: (index) => setState(() {
          currentIndex = index;
        }),
        items: [
          FlashyTabBarItem(
            icon: Icon(Icons.event),
            title: Text('Events'),
          ),
          FlashyTabBarItem(
            icon: Icon(Icons.search),
            title: Text('Search'),
          ),
          FlashyTabBarItem(
            icon: Icon(Icons.highlight),
            title: Text('Highlights'),
          ),
          FlashyTabBarItem(
            icon: Icon(Icons.settings),
            title: Text('Settings'),
          ),
        ],
      ),

      // bottomNavigationBar: BottomNavigationBar(
      //   onTap: (value) {
      //     debugPrint('Value : $value');
      //     setState(() {
      //       currentIndex = value;
      //     });
      //   },
      //   backgroundColor: Colors.white,
      //   selectedItemColor: Colors.deepOrangeAccent,
      //   unselectedItemColor: Colors.grey,
      //   selectedLabelStyle: TextStyle(
      //     fontWeight: FontWeight.bold,
      //   ),
      //   type: BottomNavigationBarType.fixed, //if start from 3 use this
      //   currentIndex: currentIndex,
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home),
      //       label: "Home",

      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.search),
      //       label: "Search",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.settings),
      //       label: "Setting",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person),
      //       label: "Person",
      //     ),
      //   ],
      // ),
    );
  }
}
