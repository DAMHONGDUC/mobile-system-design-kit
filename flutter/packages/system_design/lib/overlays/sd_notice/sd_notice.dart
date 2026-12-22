import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_card/sd_card.dart';
import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

part 'sd_notice_host.dart';

enum SDNoticeKind { success, error, info }

/// A short message drawn into the root overlay, so it shows above sheets too.
/// The kind picks a different icon, so colour is never the only signal.
class SDNotice extends StatelessWidget {
  const SDNotice({super.key, required this.message, this.kind = SDNoticeKind.success, this.actionLabel, this.onAction});

  static const Duration visibleFor = Duration(seconds: 3);

  /// Longer with an action: the message is read first, then the button.
  static const Duration visibleWithAction = Duration(seconds: 5);

  /// Takes away the notice that is up, such as when the tab it speaks of is left.
  static void dismiss() {
    _shown?.remove();
    _shown = null;
  }

  final String message;
  final SDNoticeKind kind;

  /// One thing to do about the message, such as Undo; a tap takes the notice away first. Both are set or neither.
  final String? actionLabel;
  final VoidCallback? onAction;

  bool get _hasAction => actionLabel != null && onAction != null;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final (IconData icon, Color color) = switch (kind) {
      SDNoticeKind.success => (SDGlyph.check, theme.success),
      SDNoticeKind.error => (SDGlyph.warning, theme.danger),
      SDNoticeKind.info => (SDGlyph.info, theme.primary),
    };
    final Widget body = Padding(
      // The button brings its own height.
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w16, vertical: _hasAction ? 0 : SDSpacingConstant.h12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SDIcon(icon, color: color),
          SizedBox(width: SDSpacingConstant.w8),
          Flexible(child: Text(message, style: SDTextStyle.bodyStrong(theme))),
          if (_hasAction)
            TextButton(
              onPressed: () {
                SDNotice.dismiss();
                onAction!();
              },
              child: Text(actionLabel!, style: SDTextStyle.bodyStrong(theme).copyWith(color: theme.primary)),
            ),
        ],
      ),
    );

    return Semantics(
      liveRegion: true,
      child: context.sdLook.glass ? SDGlass(borderRadius: BorderRadius.circular(SDSpacingConstant.r24), child: body) : SDCard(child: body),
    );
  }
}

extension SDNoticePresenter on SDNotice {
  /// Shows this one and takes away the one before it, if it is still up.
  void show(BuildContext context) {
    final OverlayState overlay = Overlay.of(context, rootOverlay: true);
    late final OverlayEntry entry;

    entry = OverlayEntry(
      builder: (BuildContext _) {
        return _NoticeHost(
          visibleFor: _hasAction ? SDNotice.visibleWithAction : SDNotice.visibleFor,
          tappable: _hasAction,
          onGone: () {
            if (_shown == entry) _shown = null;
            entry.remove();
          },
          child: this,
        );
      },
    );
    SDNotice.dismiss();
    _shown = entry;
    overlay.insert(entry);
  }
}

OverlayEntry? _shown;
