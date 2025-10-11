import 'dart:async';
import 'package:flick_tv_submission/home/model/video_model.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class VideoTile extends StatefulWidget {
  final Video video;
  final VoidCallback? onVideoEnd; // 👈 callback when video ends

  const VideoTile({
    super.key,
    required this.video,
    this.onVideoEnd,
  });

  @override
  State<VideoTile> createState() => _VideoTileState();
}

class _VideoTileState extends State<VideoTile> {
  late VideoPlayerController _videoController;
  late ChewieController _chewieController;
  bool _showOverlay = true;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();

    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(widget.video.url),
    );

    _chewieController = ChewieController(
      videoPlayerController: _videoController,
      autoPlay: true,
      showControlsOnInitialize: false,
      allowFullScreen: false,
      allowMuting: true,
      autoInitialize: true,
    );

    _videoController.addListener(_onVideoStatusChanged);
    _startHideTimer();
  }

  void _onVideoStatusChanged() {
    if (_videoController.value.isInitialized &&
        _videoController.value.position >= _videoController.value.duration) {
      widget.onVideoEnd?.call(); // 👈 trigger callback when video finishes
    }
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showOverlay = false);
    });
  }

  void _onUserInteraction() {
    setState(() => _showOverlay = true);
    _startHideTimer();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _videoController.removeListener(_onVideoStatusChanged);
    _chewieController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onUserInteraction,
      child: Stack(
        children: [
          Positioned.fill(child: Chewie(controller: _chewieController)),

          // Animated overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AnimatedOpacity(
              opacity: _showOverlay ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              child: IgnorePointer(
                ignoring: !_showOverlay,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black87, Colors.transparent],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.video.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.video.description ?? '',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
