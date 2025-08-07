import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List images = [
    {
      "image1":
          "https://images.sftcdn.net/images/t_app-cover-s,f_auto/p/e76d4296-43f3-493b-9d50-f8e5c142d06c/2117667014/boys-profile-picture-screenshot"
    },
    {
      "image1":
          "https://storage.pixteller.com/designs/designs-images/2019-01-10/07/profile-phote-avatar-human-girl-yellow-fashion-1-5c3784f592e84.png"
    },
    {
      "image1":
          "https://media.gettyimages.com/id/1317804578/photo/one-businesswoman-headshot-smiling-at-the-camera.jpg?s=612x612&w=gi&k=20&c=tFkDOWmEyqXQmUHNxkuR5TsmRVLi5VZXYm3mVsjee0E="
    },
    {
      "image1":
          "https://i.pinimg.com/originals/85/62/c0/8562c06df6e2fbc09a71b22036a53564.jpg"
    },
    {
      "image1":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTNjkaQHLXfokbl1GiKnXl6v7GNgnG8rb3JA&s"
    },
    {
      "image1":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTNjkaQHLXfokbl1GiKnXl6v7GNgnG8rb3JA&s"
    },
    {
      "image1":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTNjkaQHLXfokbl1GiKnXl6v7GNgnG8rb3JA&s"
    },
  ];

  List storyName = [
    {"name": "Your Story"},
    {"name": "karennne"},
    {"name": "zackjohn"},
    {"name": "kieron_d"},
    {"name": "Ibrahim"},
    {"name": "Ibrahim"},
    {"name": "Ibrahim"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xff000000),
        appBar: AppBar(
          backgroundColor: const Color(0xff121212),
          elevation: 0,
          centerTitle: true,
          leading: UiHelper.imageWidget(imageUrl: 'Camera.png'),
          title: UiHelper.imageWidget(imageUrl: 'Instagram.png'),
          actions: [
            UiHelper.imageWidget(imageUrl: 'IGTV.png'),
            UiHelper.imageWidget(imageUrl: 'Messanger.png')
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 5),
                              child: CircleAvatar(
                                radius: 40,
                                backgroundImage:
                                    NetworkImage(images[index]['image1']),
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(storyName[index]['name'])
                          ],
                        )
                      ],
                    );
                  },
                  itemCount: images.length,
                ),
              ),
              ListTile(
                leading: const CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBwgu1A5zgPSvfE83nurkuzNEoXs9DMNr8Ww&s'),
                ),
                title: Row(
                  children: [
                    const Text(
                      'joshua_l',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    UiHelper.imageWidget(
                      imageUrl: 'icon.png',
                    ),
                    const Spacer(),
                    const Icon(FontAwesomeIcons.ellipsis)
                  ],
                ),
                subtitle: const Text('Tokyo, Japan'),
              ),
              Container(
                height: 375,
                width: double.infinity,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7VHauXCtn8NKM5j8-cQIJrLXzsslaOXlfkQ&s'),
                        fit: BoxFit.cover)),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                child: Row(
                  children: [
                    UiHelper.imageWidget(imageUrl: 'Like.png'),
                    const SizedBox(
                      width: 10,
                    ),
                    UiHelper.imageWidget(imageUrl: 'Comment.png'),
                    const SizedBox(
                      width: 10,
                    ),
                    UiHelper.imageWidget(imageUrl: 'Messanger.png'),
                    const Spacer(),
                    const Icon(
                      FontAwesomeIcons.bookmark,
                      size: 24,
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://newprofilepic.photo-cdn.net//assets/images/article/profile.jpg?90af0c8'),
                      radius: 12,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      'Liked by sujal_dave and 44,686 others',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    Text(
                      'sujal_dave The game in Japan was amazing and I want ',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    Text(
                      'to share some photos',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              ListTile(
                leading: const CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRBwgu1A5zgPSvfE83nurkuzNEoXs9DMNr8Ww&s'),
                ),
                title: Row(
                  children: [
                    const Text(
                      'joshua_l',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    UiHelper.imageWidget(
                      imageUrl: 'icon.png',
                    ),
                    const Spacer(),
                    const Icon(FontAwesomeIcons.ellipsis)
                  ],
                ),
                subtitle: const Text('Tokyo, Japan'),
              ),
              Container(
                height: 375,
                width: double.infinity,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7VHauXCtn8NKM5j8-cQIJrLXzsslaOXlfkQ&s'),
                        fit: BoxFit.cover)),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                child: Row(
                  children: [
                    UiHelper.imageWidget(imageUrl: 'Like.png'),
                    const SizedBox(
                      width: 10,
                    ),
                    UiHelper.imageWidget(imageUrl: 'Comment.png'),
                    const SizedBox(
                      width: 10,
                    ),
                    UiHelper.imageWidget(imageUrl: 'Messanger.png'),
                    const Spacer(),
                    const Icon(
                      FontAwesomeIcons.bookmark,
                      size: 24,
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://newprofilepic.photo-cdn.net//assets/images/article/profile.jpg?90af0c8'),
                      radius: 12,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Text(
                      'Liked by sujal_dave and 44,686 others',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    Text(
                      'sujal_dave The game in Japan was amazing and I want ',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  children: const [
                    Text(
                      'to share some photos',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ));
  }
}
