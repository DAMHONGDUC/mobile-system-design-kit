import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

enum SDBannerKind { info, warning }

/// A note that stays on the page until what it says is no longer true: an icon, the message, an optional [action].
class SDBanner extends StatelessWidget {
  const SDBanner({super.key, required this.message, this.kind = SDBannerKind.info, this.action});

  final String message;
  final SDBannerKind kind;

  /// A button that fixes it, on its own line under the message.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final bool warning = kind == SDBannerKind.warning;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: warning ? theme.toneWash(theme.warning) : theme.accentSoft,
        borderRadius: BorderRadius.circular(SDSpacingConstant.r20),
        border: warning ? Border.all(color: theme.warning, width: SDDimension.hairline) : null,
      ),
      child: Padding(
        padding: EdgeInsets.all(SDSpacingConstant.w16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SDIcon(warning ? SDGlyph.warning : SDGlyph.info, color: warning ? theme.warning : theme.primary),
            SizedBox(width: SDSpacingConstant.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(message, style: SDTextStyle.body(theme)),
                  if (action case final Widget button) ...<Widget>[SizedBox(height: SDSpacingConstant.h12), button],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
