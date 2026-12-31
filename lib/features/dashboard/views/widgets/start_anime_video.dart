import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:chewie/chewie.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class StartAnimeVideo extends StatefulWidget {
  const new({required this.video, super.key});

  final String video;

  @override
  State<StartAnimeVideo> createState() => _StartAnimeVideoState();
}

class _StartAnimeVideoState extends State<StartAnimeVideo> {
  late final VideoPlayerController _controller;
  ChewieController? _chewieController;

  Object? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_initialiseVideo());
  }

  Future<void> _initialiseVideo() async {
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.video));

    try {
      await _controller.initialize();

      if (!mounted) return;

      _chewieController = ChewieController(
        videoPlayerController: _controller,
        autoPlay: true,
        aspectRatio: _controller.value.aspectRatio,
        deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
        materialProgressColors: ChewieProgressColors(
          playedColor: AppColors.primaryColor,
          handleColor: AppColors.primaryColor,
          backgroundColor: Colors.white24,
          bufferedColor: Colors.white38,
        ),
        placeholder: const Center(child: CupertinoActivityIndicator()),
      );

      setState(() {});
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_left_2_copy),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: _controller.value.isInitialized
              ? _controller.value.aspectRatio
              : 16 / 9,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: _buildPlayer(),
          ),
        ),
      ),
    );
  }

  Widget _buildPlayer() {
    if (_error != null) {
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Iconsax.video_remove,
              size: 32,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              'Unable to load video',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    if (_chewieController == null) {
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const LoadingIndicator(),
      );
    }

    return Theme(
      data: Theme.of(context).copyWith(platform: TargetPlatform.android),
      child: Chewie(controller: _chewieController!),
    );
  }
}
