import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';
import 'package:video_player/video_player.dart';

import 'sd_preview_media_config.dart';

/// A video that plays and loops by itself; a tap pauses it, and the bar under it moves through it.
class SDVideoPreview extends StatefulWidget {
  const SDVideoPreview({super.key, required this.config, required this.playLabel, required this.pauseLabel});

  final SDPreviewMediaConfig config;

  /// Read out for the picture, which is the button.
  final String playLabel;
  final String pauseLabel;

  @override
  State<SDVideoPreview> createState() => _SDVideoPreviewState();
}

class _SDVideoPreviewState extends State<SDVideoPreview> {
  late final VideoPlayerController _controller =
      widget.config.isAsset ? VideoPlayerController.asset(widget.config.filePath) : VideoPlayerController.file(File(widget.config.filePath));
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_start());
  }

  Future<void> _start() async {
    try {
      await _controller.initialize();
      if (!mounted) return;
      await _controller.setLooping(true);
      await _controller.play();
    } catch (error, stackTrace) {
      SDLogger.error('Media', 'Video not played', error: error, stackTrace: stackTrace, data: <String, Object?>{'path': widget.config.filePath});
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) return const SDIcon(SDGlyph.noImage, size: SDIconSize.hero, color: Colors.white);

    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: _controller,
      builder: (BuildContext _, VideoPlayerValue video, Widget? _) {
        if (!video.isInitialized) return const SDLoading(color: Colors.white);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(
              child: Semantics(
                button: true,
                label: video.isPlaying ? widget.pauseLabel : widget.playLabel,
                child: GestureDetector(
                  onTap: () => unawaited(video.isPlaying ? _controller.pause() : _controller.play()),
                  child: AspectRatio(
                    aspectRatio: video.aspectRatio,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        VideoPlayer(_controller),
                        if (!video.isPlaying) const SDIcon(Icons.play_circle_fill_rounded, size: SDIconSize.hero, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            VideoProgressIndicator(
              _controller,
              allowScrubbing: true,
              padding: EdgeInsets.symmetric(horizontal: SDDimension.gutter, vertical: SDSpacingConstant.h16),
              colors: VideoProgressColors(playedColor: context.sdTheme.primary),
            ),
          ],
        );
      },
    );
  }
}
