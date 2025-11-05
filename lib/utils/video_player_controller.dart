import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class CustomVideoController {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isInitializing = false;

  VideoPlayerController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  bool get isPlaying => _controller?.value.isPlaying ?? false;

  /// -------------------------------------------
  /// INITIALIZE VIDEO CONTROLLER (Default: Network)
  /// -------------------------------------------
  Future<void> initialize({
    required String sourcePath,
    bool isAsset = false, // optional: default false = network/file mode
    bool autoPlay = true,
    bool loop = true,
  }) async {
    if (_isInitialized || _isInitializing) return;
    _isInitializing = true;

    try {
      if (isAsset) {
        // 🎞 Asset video
        _controller = VideoPlayerController.asset(
          sourcePath,
          videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
        );
      } else if (sourcePath.startsWith('http')) {
        // 🌐 Network video
        _controller = VideoPlayerController.networkUrl(
          Uri.parse(sourcePath),
          videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
        );
      } else {
        // 💾 Local file video
        _controller = VideoPlayerController.file(
          File(sourcePath),
          videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
        );
      }

      await _controller!.initialize();
      _controller!.setLooping(loop);

      if (autoPlay) {
        await _controller!.play();
      }

      _isInitialized = true;
    } catch (e) {
      debugPrint('⚠️ Error initializing video: $e');
      _controller?.dispose();
      _controller = null;
    }

    _isInitializing = false;
  }

  /// ▶️ Play video
  Future<void> play() async {
    if (_controller != null && _isInitialized) {
      await _controller!.play();
    }
  }

  /// ⏸ Pause video
  Future<void> pause() async {
    if (_controller != null && _isInitialized) {
      await _controller!.pause();
    }
  }

  /// 🔁 Toggle Play / Pause
  Future<void> togglePlayPause() async {
    if (_controller == null || !_isInitialized) return;
    if (_controller!.value.isPlaying) {
      await _controller!.pause();
    } else {
      await _controller!.play();
    }
  }

  /// ⏩ Seek to position
  Future<void> seekTo(Duration position) async {
    if (_controller != null && _isInitialized) {
      await _controller!.seekTo(position);
    }
  }

  /// 🧹 Dispose controller
  void dispose() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
    _isInitializing = false;
  }
}
