import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  TextEditingController searchCon = TextEditingController();

  List<Map<String, String>> profileImage = [
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Ahana",
      "subtitle": "like by Ahmad",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://cdn.expertphotography.com/wp-content/uploads/2018/10/cool-profile-pictures-retouching-1.jpg",
      "title": "kiero_d, zackjohn and craig_love",
      "subtitle": "liked joshua_l photo. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_300x300.5804742914_ap2d.jpg",
      "title": "kiero_d started following ",
      "subtitle": "craig_love. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSumfgYMPZxiN1O43V6ozfAA4AnMksYzmUbHg&s",
      "title": "craig_love",
      "subtitle": "liked 8 posts. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQN8pmCkUBpnfur_9855v_RO8Ay1-APdi4W0w&s",
      "title": "maxjacobson and zackjohn liked ",
      "subtitle": "mis_potter’s post. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://static3.depositphotos.com/1000951/138/i/450/depositphotos_1380772-stock-photo-profile-of-beautiful-smiling-girl.jpg",
      "title": "karennne liked martini_rond’s",
      "subtitle": "comment: @martini_rond Nice! 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Ahana",
      "subtitle": "like by Ahmad",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://cdn.expertphotography.com/wp-content/uploads/2018/10/cool-profile-pictures-retouching-1.jpg",
      "title": "kiero_d, zackjohn and craig_love",
      "subtitle": "liked joshua_l photo. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_300x300.5804742914_ap2d.jpg",
      "title": "kiero_d started following ",
      "subtitle": "craig_love. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSumfgYMPZxiN1O43V6ozfAA4AnMksYzmUbHg&s",
      "title": "craig_love",
      "subtitle": "liked 8 posts. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQN8pmCkUBpnfur_9855v_RO8Ay1-APdi4W0w&s",
      "title": "maxjacobson and zackjohn liked ",
      "subtitle": "mis_potter’s post. 3h",
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
    {
      "image":
          "https://static3.depositphotos.com/1000951/138/i/450/depositphotos_1380772-stock-photo-profile-of-beautiful-smiling-girl.jpg",
      "title": "karennne liked martini_rond’s",
      "subtitle": "comment: @martini_rond Nice! 3h",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        toolbarHeight: 60,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Sujal_dave'),
            SizedBox(
              width: 5,
            ),
            Icon(FontAwesomeIcons.chevronDown)
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(FontAwesomeIcons.plus),
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 40,
                width: 370,
                margin: const EdgeInsets.only(left: 30),
                decoration: BoxDecoration(
                    color: const Color(0xff121212),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey, width: 1)),
                child: TextField(
                  controller: searchCon,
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
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 5, top: 10),
                  child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage:
                            NetworkImage(profileImage[index]["image"]!),
                        radius: 30,
                      ),
                      title: Text(profileImage[index]["title"]!),
                      subtitle: Text(profileImage[index]['subtitle']!),
                      trailing: const Icon(FontAwesomeIcons.camera)),
                );
              },
              itemCount: profileImage.length,
            ),
          )
        ],
      ),
    );
  }
}
