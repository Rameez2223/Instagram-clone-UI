import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchBar = TextEditingController();

  var gridImage = [
    {
      "image":
          "https://i.pinimg.com/474x/b2/60/2a/b2602abcc595143c9227610be430cfb6.jpg"
    },
    {
      "image":
          "https://images.pexels.com/photos/1366919/pexels-photo-1366919.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500"
    },
    {
      "image":
          "https://i.pinimg.com/736x/50/92/c2/5092c227345fbd184087b32de34f81ee.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZbK52OoASXR_I7pyhY39qaReNpRgZ78XDaA&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtTCLltZiknu2TOicX-x3f09oRdc0cFR0uUw&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDPYwvBW4rWtt5WP42a0fivdLcnX7zQY-9eQ&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
    {
      "image":
          "https://i.pinimg.com/474x/b2/60/2a/b2602abcc595143c9227610be430cfb6.jpg"
    },
    {
      "image":
          "https://images.pexels.com/photos/1366919/pexels-photo-1366919.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500"
    },
    {
      "image":
          "https://i.pinimg.com/736x/50/92/c2/5092c227345fbd184087b32de34f81ee.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZbK52OoASXR_I7pyhY39qaReNpRgZ78XDaA&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtTCLltZiknu2TOicX-x3f09oRdc0cFR0uUw&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDPYwvBW4rWtt5WP42a0fivdLcnX7zQY-9eQ&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
    {
      "image":
          "https://i.pinimg.com/474x/b2/60/2a/b2602abcc595143c9227610be430cfb6.jpg"
    },
    {
      "image":
          "https://images.pexels.com/photos/1366919/pexels-photo-1366919.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500"
    },
    {
      "image":
          "https://i.pinimg.com/736x/50/92/c2/5092c227345fbd184087b32de34f81ee.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZbK52OoASXR_I7pyhY39qaReNpRgZ78XDaA&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtTCLltZiknu2TOicX-x3f09oRdc0cFR0uUw&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDPYwvBW4rWtt5WP42a0fivdLcnX7zQY-9eQ&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtVl9NrmUx4nX9XnNQhf1GWwb4A36Jpmin4A&s"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      appBar: AppBar(
        toolbarHeight: 70,
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        titleSpacing: 0,
        title: Container(
          height: 40,
          width: 350,
          margin: const EdgeInsets.only(left: 30),
          decoration: BoxDecoration(
              color: const Color(0xff262626),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 1)),
          child: TextField(
            controller: searchBar,
            decoration: const InputDecoration(
                prefixIcon: Icon(
                  FontAwesomeIcons.magnifyingGlass,
                  color: Colors.grey,
                  size: 20,
                ),
                border: InputBorder.none,
                hintText: 'Search',
                hintStyle: TextStyle(fontSize: 18)),
          ),
        ),
        actions: const [Image(image: AssetImage('assets/images/tv.png'))],
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                UiHelper.customBox(
                    text: 'IGTV',
                    width: 75,
                    image: const Image(
                        image: AssetImage('assets/images/Icon1.png'))),
                UiHelper.customBox(
                    text: 'Shop',
                    width: 77,
                    image: const Image(
                        image: AssetImage('assets/images/Icon1.png'))),
                UiHelper.customBox(
                  text: 'Sports',
                  width: 58,
                ),
                UiHelper.customBox(
                  text: 'Shop',
                  width: 68,
                ),
                UiHelper.customBox(
                  text: 'Auto',
                  width: 53,
                ),
              ],
            ),
          ),
          const Divider(
            color: Colors.black,
            thickness: 2,
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                  childAspectRatio: 0.6),
              itemBuilder: (context, idex) {
                return Container(
                  height: 300,
                  width: 100,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(gridImage[idex]['image']!),
                          fit: BoxFit.cover),
                      border: Border.all(color: Colors.black, width: 2)),
                );
              },
              itemCount: gridImage.length,
            ),
          )
        ],
      ),
    );
  }
}
