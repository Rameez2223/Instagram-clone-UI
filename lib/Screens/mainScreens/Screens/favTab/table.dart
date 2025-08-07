import 'package:flutter/material.dart';

class TableScreen extends StatefulWidget {
  const TableScreen({super.key});

  @override
  State<TableScreen> createState() => _TableScreenState();
}

class _TableScreenState extends State<TableScreen> {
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
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 1,
          crossAxisSpacing: 1,
          childAspectRatio: 0.6),
      itemBuilder: (context, index) {
        return Container(
          height: 124,
          width: 124,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(gridImage[index]['image']!),
                  fit: BoxFit.cover),
              border: Border.all(color: Colors.black, width: 2)),
        );
      },
      itemCount: gridImage.length,
    );
  }
}
