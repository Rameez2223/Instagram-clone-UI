import 'package:flutter/material.dart';
import 'package:instagram_ui/Screens/mainScreens/Screens/favTab/following.dart';
import 'package:instagram_ui/Screens/mainScreens/Screens/favTab/youTab.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: const Color(0xff000000),
          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 60,
            backgroundColor: const Color(0xff121212),
            elevation: 0,
            bottom: const TabBar(
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              tabs: [
                Tab(
                  text: 'Following',
                ),
                Tab(
                  text: 'You',
                )
              ],
              labelStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xffF9F9F9)),
            ),
          ),
          body: const TabBarView(children: [FollowingTab(), ForYouScreen()]),
        ));
  }
}
