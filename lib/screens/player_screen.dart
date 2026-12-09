import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});
  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}
class _PlayerScreenState extends State<PlayerScreen> {
  late VideoPlayerController _c;
  @override
  void initState() { super.initState(); _c = VideoPlayerController.networkUrl(Uri.parse('https://example.com/video.mp4'))..initialize().then((_) => setState(() {})); }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Inacheza...')), body: Center(child: _c.value.isInitialized ? AspectRatio(aspectRatio: _c.value.aspectRatio, child: VideoPlayer(_c)) : const CircularProgressIndicator()), floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _c.value.isPlaying ? _c.pause() : _c.play()), child: Icon(_c.value.isPlaying ? Icons.pause : Icons.play_arrow)));
  }
}
