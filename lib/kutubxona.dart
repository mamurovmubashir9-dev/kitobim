import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Kutubxona",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [            Container(
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      launch(
                        "https://youtu.be/b_yUxrVycE8?si=OlV_fjL_SP0jkVMK",
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(
                            "https://i.ytimg.com/vi/b_yUxrVycE8/maxresdefault.jpg",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            launch("https://www.youtube.com/@temurkhatamov");
                          },
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(
                              "https://yt3.googleusercontent.com/_dtGz4aX4ct5gdv5OdSbQ9dK6Hdndb1fK52m25zvtMLK_5hXZifs7a4d0uvb8XNuIQvp_W9QhIk=s900-c-k-c0x00ffffff-no-rj",
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "iPhone 17 - To'liq obzor (O'zbek",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              "tilida)",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.more_vert),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Temur Khatamov . 70 ming marta . 2 hafta",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      Text(
                        "oldin",
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}