import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class LocalVideoItem {
  final String id;
  final String videoUrl;
  final String thumbnailUrl;
  final String username;
  final String profilePic;
  final String description;
  final String soundName;
  final int likes;
  final int comments;
  final int shares;
  final int favorites;
  double giftProgress=0.0;
  bool showGift;
  VideoPlayerController? controller;
  bool isInitialized = false;
  bool isInitializing = false;

  LocalVideoItem({
    required this.id,
    required this.videoUrl,
    required this.thumbnailUrl,
    this.username = 'username',
    this.profilePic = 'https://via.placeholder.com/150',
    this.description = 'Video description',
    this.soundName = 'Original Sound',
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.favorites = 0,
    this.giftProgress = 0.0,
    this.showGift=false,
    this.controller,
    this.isInitialized=false,
    this.isInitializing=false,
  });

  Future<void> initializeController() async {
    if (isInitialized || isInitializing) return;

    isInitializing = true;
    try {
      controller = VideoPlayerController.file(
        File(videoUrl),
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
      );

      await controller!.initialize();
      controller!.setLooping(true);
      isInitialized = true;
    } catch (e) {
      debugPrint('Failed to initialize video $id: $e');
      controller?.dispose();
      controller = null;
    }
    isInitializing = false;
  }

  void disposeController() {
    controller?.dispose();
    controller = null;
    isInitialized = false;
    isInitializing = false;
  }

  LocalVideoItem copyWith({
    String? id,
    String? videoUrl,
    String? thumbnailUrl,
    String? username,
    String? profilePic,
    String? description,
    String? soundName,
    int? likes,
    int? comments,
    int? shares,
    int? favorites,
    double? giftProgress,
    bool? showGift
  }) {
    return LocalVideoItem(
      id: id ?? this.id, 
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      username: username ?? this.username,
      profilePic: profilePic ?? this.profilePic,
      description: description ?? this.description,
      soundName: soundName ?? this.soundName,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      shares: shares ?? this.shares,
      favorites: favorites ?? this.favorites,
      giftProgress: giftProgress ?? this.giftProgress,
      showGift: showGift ?? this.showGift,
    )..controller = controller;
  }
}