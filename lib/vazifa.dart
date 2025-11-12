import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_liquid_swipe/flutter_liquid_swipe.dart';

// liquid_slide_page.dart ni import qiling:
// import 'liquid_slide_page.dart';

class Vazifa extends StatefulWidget {
  const Vazifa({super.key});

  @override
  State<Vazifa> createState() => _VazifaState();
}

class _VazifaState extends State<Vazifa> {
  int _selectedIndex = 0;

  // LiquidSlidePage qo'shildi
  static const List<Widget> _pages = <Widget>[
    HomePage(),
    ShortsPage(),
    LiquidSlidePage(), // AddPage o'rniga Liquid Slide
    SubscriptionsPage(),
    LibraryPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Shorts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop), // Liquid icon
            label: 'Liquid',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.subscriptions),
            label: 'Obunalar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Kutubxona',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFF667eea),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }
}

// HomePage va boshqa sahifalar avvalgidek qoladi...
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://upload.wikimedia.org/wikipedia/commons/e/ef/Youtube_logo.png",
                    ),
                  ),
                ),
              ),
              Text(
                "YouTube",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
            ],
          ),
        ),
        actions: [
          Row(
            children: [
              Icon(Icons.cast, color: Colors.black, size: 28),
              SizedBox(width: 10),
              Icon(Icons.notifications_none, color: Colors.black, size: 28),
              SizedBox(width: 10),
              Icon(Icons.search, color: Colors.black, size: 28),
              SizedBox(width: 10),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text(
                          "Hammasi",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text("Gaming", style: TextStyle(color: Colors.black)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text("Musiqa", style: TextStyle(color: Colors.black)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            _buildVideoCard(
              "https://youtu.be/b_yUxrVycE8?si=OlV_fjL_SP0jkVMK",
              "https://i.ytimg.com/vi/b_yUxrVycE8/maxresdefault.jpg",
              "https://www.youtube.com/@temurkhatamov",
              "https://yt3.googleusercontent.com/_dtGz4aX4ct5gdv5OdSbQ9dK6Hdndb1fK52m25zvtMLK_5hXZifs7a4d0uvb8XNuIQvp_W9QhIk=s900-c-k-c0x00ffffff-no-rj",
              "iPhone 17 - To'liq obzor (O'zbek tilida)",
              "Temur Khatamov . 70 ming marta . 2 hafta oldin",
            ),
            SizedBox(height: 20),
            _buildVideoCard(
              "https://youtu.be/feEKKFwDBTw?si=gsDF7TeLH_9mkJnN",
              "https://i.ytimg.com/vi/feEKKFwDBTw/maxresdefault.jpg",
              "https://www.youtube.com/@temurkhatamov",
              "https://yt3.googleusercontent.com/_dtGz4aX4ct5gdv5OdSbQ9dK6Hdndb1fK52m25zvtMLK_5hXZifs7a4d0uvb8XNuIQvp_W9QhIk=s900-c-k-c0x00ffffff-no-rj",
              "iPhone 17 Pro Max keldi - ochib ko'ramiz",
              "Temur Khatamov . 269 ming marta . 1 oy oldin",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCard(String videoUrl, String thumbnailUrl, 
      String channelUrl, String avatarUrl, String title, String info) {
    return Container(
      child: Column(
        children: [
          InkWell(
            onTap: () => launch(videoUrl),
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(thumbnailUrl),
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
                  onTap: () => launch(channelUrl),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        info,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_vert),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ShortsPage extends StatelessWidget {
  const ShortsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shorts",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildShortCard(
              "https://www.youtube.com/shorts/XRgbDBYQmgQ",
              "https://i.ytimg.com/vi/M6JIXwZR1vA/hq720_2.jpg?sqp=-oaymwEYCNAFENAFSFryq4qpAwoIARUAAIhC0AEB&rs=AOn4CLB7UdWgIFbzgfzCEMd3jPJJnFC-PA",
            ),
            SizedBox(height: 20),
            _buildShortCard(
              "https://www.youtube.com/shorts/2gU7EYH5o3U",
              "https://i.ytimg.com/vi/HKh_ME6WQyI/maxres2.jpg?sqp=-oaymwEoCIAKENAF8quKqQMcGADwAQH4Ac4FgAKACooCDAgAEAEYTiBlKC8wDw==&rs=AOn4CLD4dmf0Z19DhJlYMaNxf2lCriwStQ",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShortCard(String url, String imageUrl) {
    return Center(
      child: InkWell(
        onTap: () => launch(url),
        child: Container(
          width: 300,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}

class SubscriptionsPage extends StatelessWidget {
  const SubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Obunalar",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildVideoCard(
              "https://youtu.be/b_yUxrVycE8?si=OlV_fjL_SP0jkVMK",
              "https://i.ytimg.com/vi/b_yUxrVycE8/maxresdefault.jpg",
              "https://www.youtube.com/@temurkhatamov",
              "https://yt3.googleusercontent.com/_dtGz4aX4ct5gdv5OdSbQ9dK6Hdndb1fK52m25zvtMLK_5hXZifs7a4d0uvb8XNuIQvp_W9QhIk=s900-c-k-c0x00ffffff-no-rj",
              "iPhone 17 - To'liq obzor (O'zbek tilida)",
              "Temur Khatamov . 70 ming marta . 2 hafta oldin",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCard(String videoUrl, String thumbnailUrl, 
      String channelUrl, String avatarUrl, String title, String info) {
    return Container(
      child: Column(
        children: [
          InkWell(
            onTap: () => launch(videoUrl),
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(thumbnailUrl),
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
                  onTap: () => launch(channelUrl),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        info,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_vert),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildVideoCard(
              "https://youtu.be/b_yUxrVycE8?si=OlV_fjL_SP0jkVMK",
              "https://i.ytimg.com/vi/b_yUxrVycE8/maxresdefault.jpg",
              "https://www.youtube.com/@temurkhatamov",
              "https://yt3.googleusercontent.com/_dtGz4aX4ct5gdv5OdSbQ9dK6Hdndb1fK52m25zvtMLK_5hXZifs7a4d0uvb8XNuIQvp_W9QhIk=s900-c-k-c0x00ffffff-no-rj",
              "iPhone 17 - To'liq obzor (O'zbek tilida)",
              "Temur Khatamov . 70 ming marta . 2 hafta oldin",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCard(String videoUrl, String thumbnailUrl, 
      String channelUrl, String avatarUrl, String title, String info) {
    return Container(
      child: Column(
        children: [
          InkWell(
            onTap: () => launch(videoUrl),
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(thumbnailUrl),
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
                  onTap: () => launch(channelUrl),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        info,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_vert),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
