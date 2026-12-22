import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_glyph_v6/sd_glyph_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_motion_v6/sd_motion_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Bottom sheet container: rounded top, keyboard-aware, on the root navigator.
class SdSheetV6 extends StatelessWidget {
  const SdSheetV6({super.key, required this.closeLabel, required this.child});

  /// The most of the screen's height a sheet may take (owner's rule); a taller body scrolls inside its own sheet.
  static const double maxHeightFactor = 0.8;

  /// The close button's tooltip, read out too.
  final String closeLabel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    // The top bar of every sheet: a grabber over the content, and a close button at the right level with the sheet's title.
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * maxHeightFactor),
        child: SafeArea(
          top: false,
          child: Stack(
            children: <Widget>[
              Padding(padding: EdgeInsets.fromLTRB(SdDimensionV6.gutter, SdSpacingConstant.h24, SdDimensionV6.gutter, SdDimensionV6.bottomGap(context)), child: child),
              Positioned(
                top: SdSpacingConstant.h8,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: SdDimensionV6.sheetGrabberWidth,
                    height: SdSpacingConstant.h4,
                    decoration: BoxDecoration(color: theme.line, borderRadius: BorderRadius.circular(SdSpacingConstant.r999)),
                  ),
                ),
              ),
              Positioned(
                top: SdSpacingConstant.h12,
                right: SdSpacingConstant.w8,
                child: IconButton(
                  tooltip: closeLabel,
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: SdIconV6(SdGlyphV6.close, color: theme.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension SdSheetPresenterV6 on SdSheetV6 {
  Future<T?> show<T>(BuildContext context) => showSdSheetV6<T>(context, sheet: this);
}

/// Every sheet the same in both looks: the full screen width, rounded top corners, solid in the card colour (no glass, no gradient).
/// The field being typed in loses focus first, so closing the sheet never hands it the keyboard back.
/// [sheet] is an [SdSheetV6], or an app's widget that builds one with its own strings.
Future<T?> showSdSheetV6<T>(BuildContext context, {required Widget sheet}) {
  FocusManager.instance.primaryFocus?.unfocus();

  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: context.sdTheme6.surface,
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    constraints: const BoxConstraints(maxWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(SdSpacingConstant.r24))),
    sheetAnimationStyle: AnimationStyle(duration: SdMotionV6.of(context, SdMotionV6.base)),
    builder: (BuildContext _) => sheet,
  );
}
