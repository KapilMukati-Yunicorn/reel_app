import 'package:flutter/material.dart';
import 'package:reel_app/model/user_model.dart';
import 'package:reel_app/utils/video_player_controller.dart';
import 'package:video_player/video_player.dart';

class NetworkVideoScreen extends StatefulWidget {
  const NetworkVideoScreen({super.key});

  @override
  State<NetworkVideoScreen> createState() => _NetworkVideoScreenState();
}

class _NetworkVideoScreenState extends State<NetworkVideoScreen> {
  final CustomVideoController _videoController = CustomVideoController();

  final String path =
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4";

  double _sheetExtent = 0.1;
  bool _isExpanded = false;
  bool _showSheet = false;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    await _videoController.initialize(
      sourcePath: path,
      autoPlay: true,
      isAsset: false,
      loop: true,
    );
    setState(() {});
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  void _openSheet() {
    setState(() {
      _showSheet = true;
      _isExpanded = true;
      _videoController.pause();
    });
  }

  void _closeSheet() {
    setState(() {
      _showSheet = false;
      _isExpanded = false;
      _videoController.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = _videoController.controller;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: controller != null && _videoController.isInitialized
            ? Stack(
                children: [
                  /// Background color when video shrinks
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    color: _isExpanded ? Colors.white : Colors.black,
                  ),

                  ///  Resizable video area
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    top: _isExpanded ? 40 : 0,
                    left: _isExpanded ? width * 0.30 : 0,
                    right: _isExpanded ? width * 0.30 : 0,
                    height: _isExpanded ? height * 0.25 : height,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(_isExpanded ? 10 : 0),
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          width: controller.value.size.width,
                          height: controller.value.size.height,
                          child: VideoPlayer(controller),
                        ),
                      ),
                    ),
                  ),

                  /// Gesture Detector (drag up/down)
                  GestureDetector(
                    onVerticalDragUpdate: (details) {
                      if (details.primaryDelta! < -10) {
                        _openSheet();
                      } else if (details.primaryDelta! > 10) {
                        _closeSheet();
                      }
                    },
                    child: Container(
                      color: Colors.transparent,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Row(
                            children: [
                              const SizedBox(width: 10),
                              InkWell(
                                onTap: _openSheet,
                                child: const CircleAvatar(
                                  radius: 25,
                                  child: Icon(Icons.person),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  ///Draggable Scrollable Sheet
                  if (_showSheet)
                    NotificationListener<DraggableScrollableNotification>(
                      onNotification: (notification) {
                        setState(() {
                          _sheetExtent = notification.extent;
                          if (_sheetExtent <= 0.6 && _isExpanded) {
                            _closeSheet();
                          }
                        });
                        return true;
                      },
                      child: DraggableScrollableSheet(
                        initialChildSize: 0.65,
                        minChildSize: 0.1,
                        maxChildSize: 0.65,
                        snap: true,
                        builder: (context, scrollController) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: ListView(
                              controller: scrollController,
                              children: [
                                const SizedBox(height: 12),
                                Center(
                                  child: Container(
                                    height: 5,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    "Who viewed your story",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),

                                ListView.builder(
                                  itemCount: userList.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return ListTile(
                                      leading: CircleAvatar(
                                        radius: 30,
                                        backgroundImage:
                                            userList[index].imageUrl != ""
                                            ? NetworkImage(
                                                userList[index].imageUrl,
                                              )
                                            : AssetImage(
                                                "assets/images/reel_img5.png",
                                              ),
                                      ),
                                      title: Text(userList[index].userId),
                                      subtitle: Text(userList[index].name),
                                      trailing: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.more_vert,
                                            color: Colors.black,
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.near_me,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              )
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
