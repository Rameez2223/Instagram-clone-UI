import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/Screens/mainScreens/Screens/favTab/table.dart';

import '../../../widgets/uihelper.dart';
import 'favTab/content.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xff000000),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              backgroundColor: const Color(0xff121212),
              automaticallyImplyLeading: false,
              elevation: 0,
              pinned: true,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(FontAwesomeIcons.lock),
                  SizedBox(width: 5),
                  Text(
                    'Sujal_dave',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
              actions: const [
                Padding(
                  padding: EdgeInsets.only(right: 15),
                  child: Icon(FontAwesomeIcons.bars),
                )
              ],
            ),
            SliverToBoxAdapter(child: _buildProfileContent()),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                const TabBar(
                  indicatorColor: Colors.white,
                  tabs: [
                    Tab(icon: Icon(FontAwesomeIcons.tableCells)),
                    Tab(icon: Icon(FontAwesomeIcons.addressBook)),
                  ],
                ),
              ),
            ),
          ],
          body: const TabBarView(
            children: [
              TableScreen(),
              ContentBook(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    return Column(
      children: [
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://cdn.vectorstock.com/i/500p/15/31/guy-faceless-character-avatar-picture-vector-54411531.jpg'),
                radius: 50,
              ),
              Column(
                children: const [
                  Text('54',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                  Text('Posts',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 18)),
                ],
              ),
              Column(
                children: const [
                  Text('834',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                  Text('Followers',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 18)),
                ],
              ),
              Column(
                children: const [
                  Text('162',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                  Text('Following',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 18)),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Sujal Dave',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                  SizedBox(height: 5),
                  Text('Digital goodies designer @pixsellz ',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 16)),
                  SizedBox(height: 5),
                  Text('Everything is designed.',
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 16)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        UiHelper.customButtons(callback: () {}, buttonName: 'Edit Profile'),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                        color: Color(0xff121212), shape: BoxShape.circle),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://www.shutterstock.com/image-vector/plus-icon-black-background-260nw-1262819872.jpg'),
                      radius: 35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('New')
                ],
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                        color: Color(0xff121212), shape: BoxShape.circle),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsynwv-5qtogtOwJbIjaPFJUmHpzhxgqIAug&s'),
                      radius: 35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('Friends')
                ],
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                        color: Color(0xff121212), shape: BoxShape.circle),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStTn-OPzwEj6YtzYlZop0YsXJrGtPUmO7PXTyKcYtybZiDuyA3a7csfTq2jShPctpw9LA&usqp=CAU'),
                      radius: 35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('Sports')
                ],
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                        color: Color(0xff121212), shape: BoxShape.circle),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://dl.memuplay.com/new_market/img/com.vicman.newprofilepic.icon.2025-01-21-19-36-35.png'),
                      radius: 35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('Design')
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 5),
        const Divider(),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _TabBarDelegate(this._tabBar);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: const Color(0xff000000),
      child: _tabBar,
    );
  }

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
