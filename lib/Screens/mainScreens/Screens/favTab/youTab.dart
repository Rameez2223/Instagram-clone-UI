import 'package:flutter/material.dart';

class ForYouScreen extends StatefulWidget {
  const ForYouScreen({super.key});

  @override
  State<ForYouScreen> createState() => _ForYouScreenState();
}

class _ForYouScreenState extends State<ForYouScreen> {
  List<Map<String, String>> profileImage = [
    {
      "image":
          "https://images.sftcdn.net/images/t_app-cover-s,f_auto/p/e76d4296-43f3-493b-9d50-f8e5c142d06c/2117667014/boys-profile-picture-screenshot",
      "title": "Ali Kha",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "martini_rond started",
      "subtitle": "following you. 3d",
      "message": "Message",
      "follow": "Follow"
    },
    {
      "image":
          "https://englishleaflet.com/wp-content/uploads/2025/04/whatsapp-dp-80-e1744744670618.jpg",
      "title": "Atif Khan",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://t4.ftcdn.net/jpg/06/08/55/73/360_F_608557356_ELcD2pwQO9pduTRL30umabzgJoQn5fnd.jpg",
      "title": "Josif",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Juliya",
      "subtitle": "following you. 1W",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1532074205216-d0e1f4b87368?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8d29tYW4lMjBwcm9maWxlfGVufDB8fDB8fHww",
      "title": "Ahana",
      "subtitle": "following you. 2d",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyW2MAFrFnfa_bT1jSttLbmvfotJcqQyCCGg&s",
      "title": "mis_potter",
      "subtitle": "following you. 7d",
    },
    {
      "image":
          "https://images.sftcdn.net/images/t_app-cover-s,f_auto/p/e76d4296-43f3-493b-9d50-f8e5c142d06c/2117667014/boys-profile-picture-screenshot",
      "title": "Ali Kha",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "martini_rond started",
      "subtitle": "following you. 3d",
      "message": "Message",
      "follow": "Follow"
    },
    {
      "image":
          "https://englishleaflet.com/wp-content/uploads/2025/04/whatsapp-dp-80-e1744744670618.jpg",
      "title": "Atif Khan",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://t4.ftcdn.net/jpg/06/08/55/73/360_F_608557356_ELcD2pwQO9pduTRL30umabzgJoQn5fnd.jpg",
      "title": "Josif",
      "subtitle": "following you. 3d",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Juliya",
      "subtitle": "following you. 1W",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1532074205216-d0e1f4b87368?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8d29tYW4lMjBwcm9maWxlfGVufDB8fDB8fHww",
      "title": "Ahana",
      "subtitle": "following you. 2d",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyW2MAFrFnfa_bT1jSttLbmvfotJcqQyCCGg&s",
      "title": "mis_potter",
      "subtitle": "following you. 7d",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 20,
          ),
          const Text(
            'Follow Requests',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: ((context, index) {
                final isMessage = index < 2;
                final buttontext = isMessage ? 'Message' : 'Follow';
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage:
                          NetworkImage(profileImage[index]['image']!),
                    ),
                    title: Text(profileImage[index]['title']!),
                    subtitle: Text(profileImage[index]['subtitle']!),
                    trailing: Container(
                      width: 90,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isMessage
                            ? Colors.transparent
                            : const Color(0xff3797EF),
                        border: Border.all(color: Colors.black45, width: 1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                          child: Text(
                        buttontext,
                        style: TextStyle(
                          color: isMessage ? Colors.white : Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      )),
                    ),
                  ),
                );
              }),
              itemCount: profileImage.length,
            ),
          ),
        ],
      ),
    );
  }
}
