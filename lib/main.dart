import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math' as math;

void main() => runApp(
      DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => MyApp(),
      ),
    );

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: Vazifa(),
    );
  }
}

// =============================================
// VAZIFA - MAIN SCREEN WITH BOTTOM NAVIGATION
// =============================================

class Vazifa extends StatefulWidget {
  const Vazifa({super.key});

  @override
  State<Vazifa> createState() => _VazifaState();
}

class _VazifaState extends State<Vazifa> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    ShortsPage(),
    LiquidSlidePage(),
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
            icon: Icon(Icons.water_drop),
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

// =============================================
// HOME PAGE
// =============================================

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
                    _buildCategoryChip("Hammasi", true),
                    SizedBox(width: 10),
                    _buildCategoryChip("Gaming", false),
                    SizedBox(width: 10),
                    _buildCategoryChip("Musiqa", false),
                    SizedBox(width: 10),
                    _buildCategoryChip("Jonli", false),
                    SizedBox(width: 10),
                    _buildCategoryChip("Footbal", false),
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
            SizedBox(height: 20),
            _buildVideoCard(
              "https://youtu.be/KrLj6nc516A?si=YK_IqbywF5lbr6BZ",
              "https://i.ytimg.com/vi/KrLj6nc516A/maxresdefault.jpg",
              "https://www.youtube.com/@MrBeast",
              "https://i.pinimg.com/736x/fb/dc/f4/fbdcf4b9742a55e3434de52b6cba87fb.jpg",
              "\$1 vs \$100,000,000 Car!",
              "MrBeast . 501 mln marta . 2 yil oldin",
            ),
            SizedBox(height: 20),
            _buildVideoCard(
              "https://youtu.be/pe_ejTiIcSs?si=famX-oYGqy3vmxfy",
              "https://i.ytimg.com/vi/pe_ejTiIcSs/maxresdefault.jpg",
              "https://www.youtube.com/@MrBeast",
              "https://i.pinimg.com/736x/fb/dc/f4/fbdcf4b9742a55e3434de52b6cba87fb.jpg",
              "Lose 100 LBs, Win \$250,000!",
              "MrBeast . 208 mln marta . 4 oy oldin",
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      height: 30,
      width: 80,
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.grey[300],
        borderRadius: BorderRadius.circular(7),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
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

// =============================================
// SHORTS PAGE
// =============================================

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
            SizedBox(height: 20),
            _buildShortCard(
              "https://www.youtube.com/shorts/3MkQ6cxf0ug",
              "https://tse4.mm.bing.net/th/id/OIP.2KwfcBfLZCicatQcHd-A2wHaFj?rs=1&pid=ImgDetMain&o=7&rm=3",
            ),
            SizedBox(height: 20),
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

// =============================================
// LIQUID SLIDE PAGE
// =============================================

class LiquidSlidePage extends StatefulWidget {
  const LiquidSlidePage({Key? key}) : super(key: key);

  @override
  State<LiquidSlidePage> createState() => _LiquidSlidePageState();
}

class _LiquidSlidePageState extends State<LiquidSlidePage>
    with TickerProviderStateMixin {
  late AnimationController _liquidController;
  late AnimationController _slideController;
  late AnimationController _dropController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _liquidController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _dropController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _slideAnimation = CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );

    _slideController.forward();
  }

  @override
  void dispose() {
    _liquidController.dispose();
    _slideController.dispose();
    _dropController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF667eea),
            Color(0xFF764ba2),
            Color(0xFF8B5CF6),
          ],
        ),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _liquidController,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: LiquidPainter(_liquidController.value),
              );
            },
          ),
          AnimatedBuilder(
            animation: _dropController,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: DropsPainter(_dropController.value),
              );
            },
          ),
          Center(
            child: Container(
              margin: const EdgeInsets.all(24),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 60,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, -1),
                      end: Offset.zero,
                    ).animate(_slideAnimation),
                    child: const Text(
                      'Liquid Slide',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2,
                        shadows: [
                          Shadow(
                            color: Colors.black38,
                            offset: Offset(2, 2),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: const Text(
                      'Suyuqlik kabi oqib ketadigan\nanimatsiyalar bilan zamonaviy\nva ajoyib Flutter dizayni',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        height: 1.6,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildAnimatedButton(),
                  ),
                ],
              ),
            ),
          ),
          ...List.generate(20, (index) {
            return AnimatedBuilder(
              animation: _liquidController,
              builder: (context, child) {
                return Positioned(
                  left: (MediaQuery.of(context).size.width * (index / 20) +
                          math.sin(_liquidController.value * 2 * math.pi +
                                  index) *
                              50)
                      .clamp(0, MediaQuery.of(context).size.width),
                  top: (MediaQuery.of(context).size.height *
                          ((index % 5) / 5) +
                          math.cos(_liquidController.value * 2 * math.pi +
                                  index) *
                              30)
                      .clamp(0, MediaQuery.of(context).size.height),
                  child: Container(
                    width: 4 + (index % 3) * 2,
                    height: 4 + (index % 3) * 2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          Colors.white.withOpacity(0.2 + (index % 3) * 0.1),
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAnimatedButton() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(seconds: 2),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 1.0 + math.sin(value * math.pi * 2) * 0.03,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                '🎉 Ajoyib! Liquid Slide ishga tushdi!',
                style: TextStyle(fontSize: 16),
              ),
              backgroundColor: Colors.deepPurple,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 50,
            vertical: 18,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Text(
            'Boshlash',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class LiquidPainter extends CustomPainter {
  final double animation;

  LiquidPainter(this.animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.3),
          Colors.white.withOpacity(0.1),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(
          size.width / 2 + math.cos(animation * 2 * math.pi) * 100,
          size.height / 2 + math.sin(animation * 2 * math.pi) * 100,
        ),
        radius: size.width * 0.7,
      ));

    canvas.drawCircle(
      Offset(
        size.width / 2 + math.cos(animation * 2 * math.pi) * 100,
        size.height / 2 + math.sin(animation * 2 * math.pi) * 100,
      ),
      size.width * 0.7,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class DropsPainter extends CustomPainter {
  final double animation;

  DropsPainter(this.animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final drops = [
      {'x': 0.2, 'size': 15.0, 'delay': 0.0},
      {'x': 0.5, 'size': 20.0, 'delay': 0.33},
      {'x': 0.8, 'size': 18.0, 'delay': 0.66},
      {'x': 0.35, 'size': 12.0, 'delay': 0.5},
      {'x': 0.65, 'size': 16.0, 'delay': 0.8},
    ];

    for (var drop in drops) {
      final x = size.width * (drop['x'] as double);
      final dropSize = drop['size'] as double;
      final delay = drop['delay'] as double;
      final adjustedAnimation = (animation + delay) % 1.0;
      final y = size.height * adjustedAnimation;
      final opacity = adjustedAnimation < 0.5
          ? adjustedAnimation * 2
          : (1 - adjustedAnimation) * 2;

      paint.color = Colors.white.withOpacity(0.3 * opacity);
      canvas.drawCircle(Offset(x, y), dropSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// =============================================
// SUBSCRIPTIONS PAGE
// =============================================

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

// =============================================
// LIBRARY PAGE
// =============================================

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