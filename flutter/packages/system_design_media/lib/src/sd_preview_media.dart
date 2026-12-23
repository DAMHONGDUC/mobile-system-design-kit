import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

import 'sd_image_preview.dart';
import 'sd_preview_media_config.dart';
import 'sd_video_preview.dart';

/// Photos and videos over the whole screen, one to a page, with which of how many it is.
///
/// Black in light and dark alike: a picture is judged against black, and the letterbox around it disappears.
class SDPreviewMedia extends StatefulWidget {
  const SDPreviewMedia({
    super.key,
    required this.items,
    required this.closeLabel,
    required this.playLabel,
    required this.pauseLabel,
    this.initialIndex = 0,
  });

  final List<SDPreviewMediaConfig> items;
  final int initialIndex;
  final String closeLabel;
  final String playLabel;
  final String pauseLabel;

  /// Opens it over everything, the tab bar included.
  Future<void> show(BuildContext context) => Navigator.of(context, rootNavigator: true).push<void>(
        PageRouteBuilder<void>(
          fullscreenDialog: true,
          transitionDuration: SDMotion.of(context, SDMotion.base),
          reverseTransitionDuration: SDMotion.of(context, SDMotion.base),
          pageBuilder: (BuildContext _, Animation<double> _, Animation<double> _) {
            return this;
          },
          transitionsBuilder: (BuildContext _, Animation<double> animation, Animation<double> _, Widget child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );

  @override
  State<SDPreviewMedia> createState() => _SDPreviewMediaState();
}

class _SDPreviewMediaState extends State<SDPreviewMedia> {
  late final PageController _pages = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Material(
        color: Colors.black,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w8),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      tooltip: widget.closeLabel,
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const SDIcon(SDGlyph.close, size: SDIconSize.large, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        '${_index + 1}/${widget.items.length}',
                        textAlign: TextAlign.center,
                        style: SDTextStyle.amount(context.sdTheme).copyWith(color: Colors.white),
                      ),
                    ),
                    SizedBox(width: SDDimension.touchTarget),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pages,
                  itemCount: widget.items.length,
                  onPageChanged: (int index) => setState(() => _index = index),
                  itemBuilder: (BuildContext _, int index) {
                    final SDPreviewMediaConfig item = widget.items[index];

                    return Center(
                      child: item.isVideo
                          ? SDVideoPreview(config: item, playLabel: widget.playLabel, pauseLabel: widget.pauseLabel)
                          : SDImagePreview(config: item),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
