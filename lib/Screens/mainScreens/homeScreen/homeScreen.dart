import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../Screens/add.dart';
import '../Screens/fav.dart';
import '../Screens/mainScreen.dart';
import '../Screens/profile.dart';
import '../Screens/search.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _increment = 0;

  final List<Widget> _page = const [
    MainScreen(),
    SearchScreen(),
    AddScreen(),
    FavouriteScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      body: _page[_increment],
      bottomNavigationBar: SizedBox(
        height: 70,
        child: BottomNavigationBar(
          backgroundColor: const Color(0xff121212),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          currentIndex: _increment,
          onTap: (index) {
            setState(() {
              _increment = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.house), label: ''),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.magnifyingGlass), label: ''),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.plus), label: ''),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.heart), label: ''),
            BottomNavigationBarItem(
                icon: Icon(FontAwesomeIcons.user), label: ''),
          ],
        ),
      ),
    );
  }
}
