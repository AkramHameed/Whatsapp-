import 'package:flutter/material.dart';
import 'package:whatsapp2/Chat_Summery_Widget.dart';
import 'package:whatsapp2/Screens/chat_details_screen.dart';

class ChatsScreen extends StatelessWidget {
  ChatsScreen({super.key});
  List summeries = [
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image3.jpg",
      "isRead": false,
    },
    {
      "name": "رمزي ",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image2.jpg",
      "isRead": true,
    },
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 5,
      "imagePath": "images/image8.jpg",
      "isRead": true,
    },
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image7.jpg",
      "isRead": true,
    },
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image6.jpg",
      "isRead": true,
    },
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image4.jpg",
      "isRead": true,
    },
    {
      "name": "ابراهيم",
      "time": "8:00",
      "massage": "اهلا وسهلا ",
      "massageCount": 10,
      "imagePath": "images/image1.jpg",
      "isRead": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: ListView.builder(
        itemCount: summeries.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(
                    contactName: summeries[index]["name"],
                    imagePath: summeries[index]["imagePath"],
                  ),
                ),
              );
            },

            child: ChatSumery(
              name: summeries[index]["name"],
              imagePath: summeries[index]["imagePath"],
              massage: summeries[index]["massage"],
              massageCount: summeries[index]["massageCount"],
              time: summeries[index]["time"],
              isRead: summeries[index]["isRead"],
            ),
          );
        },
      ),
    );
  }
}
