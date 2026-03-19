import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelVideoPlayer extends StatefulWidget {
  final String videoUrl;

  const ReelVideoPlayer({
    super.key,
    required this.videoUrl,
  });

  @override
  State<ReelVideoPlayer> createState() => _ReelVideoPlayerState();
}

class _ReelVideoPlayerState extends State<ReelVideoPlayer> {
  late VideoPlayerController _controller;
  bool hasError = false;

  @override
  void initState() {
    super.initState();

    if (widget.videoUrl.isEmpty) {
      hasError = true;
      return;
    }

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    );

    _controller.initialize().then((_) {
      if (mounted) {
        setState(() {});
      }

      _controller.setLooping(true);
      _controller.play();
    }).catchError((error) {
      setState(() {
        hasError = true;
      });
    });
  }

  @override
  void dispose() {
    if (!hasError) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (hasError) {
      return const Center(
        child: Icon(
          Icons.error_outline,
          color: Colors.white,
          size: 40,
        ),
      );
    }

    if (!_controller.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }
}