import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerItem extends StatefulWidget {
  final String videoUrl;
  final String username;
  final String title;

  const VideoPlayerItem({
    super.key,
    required this.videoUrl,
    required this.username,
    required this.title,
  });

  @override
  State<VideoPlayerItem> createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem> {
  late VideoPlayerController _controller;
  bool isPlaying = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapVideo() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      setState(() {
        isPlaying = false;
      });
    } else {
      _controller.play();
      setState(() {
        isPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        GestureDetector(
          onTap: _onTapVideo,
          child: _controller.value.isInitialized
              ? SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          )
              : const Center(child: CircularProgressIndicator()),
        ),

        // Bottom Left: username & title
        Positioned(
          bottom: 60,
          left: 15,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.username,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: 250,
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Right side buttons
        Positioned(
          right: 15,
          bottom: 80,
          child: Column(
            children: [
              _buildIconButton(Icons.favorite, "1.2K"),
              const SizedBox(height: 25),
              _buildIconButton(Icons.chat_bubble_outline, "345"),
              const SizedBox(height: 25),
              _buildIconButton(Icons.share, "Share"),
            ],
          ),
        ),

        // Play/Pause icon center
        if (!isPlaying)
          const Center(
            child: Icon(Icons.play_arrow, color: Colors.white, size: 70),
          ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 35),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}