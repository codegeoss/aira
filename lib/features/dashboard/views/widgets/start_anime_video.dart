import 'package:aira/core/core.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class StartAnimeVideo extends StatefulWidget {
  const StartAnimeVideo({
    required this.video,
    super.key,
  });
  final String video;
  @override
  State<StartAnimeVideo> createState() => _StartAnimeVideoState();
}

class _StartAnimeVideoState extends State<StartAnimeVideo> {
  late VideoPlayerController _controller;
  late ChewieController _chewieController;

  @override
  void initState() {
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.video));

    // _controller.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _controller,
      looping: true,
      autoPlay: true,
      deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
      aspectRatio: 15 / 10,
      placeholder: const Center(child: CupertinoActivityIndicator()),
      materialProgressColors: ChewieProgressColors(
        playedColor: AppColors.primaryColor,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _controller.value.aspectRatio,
      child: _createVideoContainer(),
    );
  }

  Widget _createVideoContainer() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Theme(
        data: Theme.of(context).copyWith(platform: TargetPlatform.android),
        child: Chewie(controller: _chewieController),
      ),
    );
  }
}
