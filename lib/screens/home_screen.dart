import 'package:flutter/material.dart';
import '../widgets/video_player_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> videos = [
    {
      "videoUrl": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
      "username": "@daniel",
      "title": "Awesome Flutter TikTok clone!"
    },
    {
      "videoUrl": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      "username": "@sophia",
      "title": "Building a TikTok UI in Flutter"
    },
    {
      "videoUrl": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
      "username": "@alex",
      "title": "Like, share and follow!"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return VideoPlayerItem(
            videoUrl: video["videoUrl"]!,
            username: video["username"]!,
            title: video["title"]!,
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey[400],
        backgroundColor: Colors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
      backgroundColor: Colors.black,
    );
  }
}