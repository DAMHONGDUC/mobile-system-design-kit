import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'sd_preview_media_config.dart';
import 'sd_video_metadata.dart';

/// A video's tile: its first picture, with a camera and its length along the bottom.
class SDVideoPlaceholder extends StatefulWidget {
  const SDVideoPlaceholder({super.key, required this.config, required this.width, required this.height, this.radius});

  final SDPreviewMediaConfig config;
  final double width;
  final double height;

  /// Corner radius; the one of [SDImage] unless given.
  final double? radius;

  @override
  State<SDVideoPlaceholder> createState() => _SDVideoPlaceholderState();
}

class _SDVideoPlaceholderState extends State<SDVideoPlaceholder> {
  late Future<SDVideoMetadata> _metadata = readVideoMetadata(widget.config);

  @override
  void didUpdateWidget(SDVideoPlaceholder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.config.filePath != widget.config.filePath) _metadata = readVideoMetadata(widget.config);
  }

  static String _clock(Duration length) {
    final String seconds = (length.inSeconds % 60).toString().padLeft(2, '0');

    return '${length.inMinutes.toString().padLeft(2, '0')}:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return FutureBuilder<SDVideoMetadata>(
      future: _metadata,
      builder: (BuildContext _, AsyncSnapshot<SDVideoMetadata> snapshot) {
        final String? thumbnail = snapshot.data?.thumbnail;
        final Duration? duration = snapshot.data?.duration;

        return ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius ?? SDSpacingConstant.r12),
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ColoredBox(color: theme.chip),
                if (thumbnail != null) SDImage(image: FileImage(File(thumbnail)), radius: 0),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    color: theme.surface.withValues(alpha: SDTheme.onMediaOpacity),
                    padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w4, vertical: SDSpacingConstant.h2),
                    child: Row(
                      children: <Widget>[
                        const SDIcon(Icons.videocam_rounded, size: SDIconSize.small),
                        const Spacer(),
                        if (duration != null) Text(_clock(duration), style: SDTextStyle.note(theme).copyWith(color: theme.ink, fontFeatures: SDTextStyle.tabular)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
