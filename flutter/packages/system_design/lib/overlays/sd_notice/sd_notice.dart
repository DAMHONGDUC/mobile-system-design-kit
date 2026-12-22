import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_card/sd_card.dart';
import '../../surfaces/sd_glass/sd_glass.dart';
import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

enum SDNoticeKind { success, error, info }

/// A short message drawn into the root overlay, so it shows above sheets too.
/// The kind picks a different icon, so colour is never the only signal.
class SDNotice extends StatelessWidget {
  const SDNotice({super.key, required this.message, this.kind = SDNoticeKind.success});

  static const Duration visibleFor = Duration(seconds: 3);

  final String message;
  final SDNoticeKind kind;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final (IconData icon, Color color) = switch (kind) {
      SDNoticeKind.success => (SDGlyph.check, theme.success),
      SDNoticeKind.error => (SDGlyph.warning, theme.danger),
      SDNoticeKind.info => (SDGlyph.info, theme.primary),
    };
    final Widget body = Padding(
      padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w16, vertical: SDSpacingConstant.h12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SDIcon(icon, color: color),
          SizedBox(width: SDSpacingConstant.w8),
          Flexible(child: Text(message, style: SDTextStyle.bodyStrong(theme))),
        ],
      ),
    );

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: SDDimension.gutter, vertical: SDSpacingConstant.h8),
          child: context.sdLook.glass ? SDGlass(borderRadius: BorderRadius.circular(SDSpacingConstant.r24), child: body) : SDCard(child: body),
        ),
      ),
    );
  }
}

extension SDNoticePresenter on SDNotice {
  void show(BuildContext context) {
    final OverlayState overlay = Overlay.of(context, rootOverlay: true);
    final OverlayEntry entry = OverlayEntry(
      builder: (BuildContext _) => Material(type: MaterialType.transparency, child: this),
    );

    overlay.insert(entry);
    Timer(SDNotice.visibleFor, entry.remove);
  }
}
