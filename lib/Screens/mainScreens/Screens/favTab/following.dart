import 'package:flutter/material.dart';

class FollowingTab extends StatefulWidget {
  const FollowingTab({super.key});

  @override
  State<FollowingTab> createState() => _FollowingTabState();
}

class _FollowingTabState extends State<FollowingTab> {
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
      "contain":
          "https://www.newmynamepix.com/upload/post/sample/1589450747_Name_Write_Awesome_Looking_Girl_Profile_Pictures_Download_Free.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(left: 5, top: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(profileImage[index]["image"]!),
              radius: 30,
            ),
            title: Text(profileImage[index]["title"]!),
            subtitle: Text(profileImage[index]['subtitle']!),
            trailing: SizedBox(
              height: 44,
              width: 44,
              child:
                  Image(image: NetworkImage(profileImage[index]['contain']!)),
            ),
          ),
        );
      },
      itemCount: profileImage.length,
    );
  }
}
