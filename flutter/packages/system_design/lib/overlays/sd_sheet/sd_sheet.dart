import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// Bottom sheet container: rounded top, keyboard-aware, on the root navigator.
class SDSheet extends StatelessWidget {
  const SDSheet({super.key, required this.closeLabel, required this.child});

  /// The most of the screen's height a sheet may take (owner's rule); a taller body scrolls inside its own sheet.
  static const double maxHeightFactor = 0.8;

  /// The close button's tooltip, read out too.
  final String closeLabel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    // The top bar of every sheet: a grabber over the content, and a close button at the right level with the sheet's title.
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * maxHeightFactor),
        child: SafeArea(
          top: false,
          child: Stack(
            children: <Widget>[
              Padding(padding: EdgeInsets.fromLTRB(SDDimension.gutter, SDSpacingConstant.h24, SDDimension.gutter, SDDimension.bottomGap(context)), child: child),
              Positioned(
                top: SDSpacingConstant.h8,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: SDDimension.sheetGrabberWidth,
                    height: SDSpacingConstant.h4,
                    decoration: BoxDecoration(color: theme.line, borderRadius: BorderRadius.circular(SDSpacingConstant.r999)),
                  ),
                ),
              ),
              Positioned(
                top: SDSpacingConstant.h12,
                right: SDSpacingConstant.w8,
                child: IconButton(
                  tooltip: closeLabel,
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: SDIcon(SDGlyph.close, color: theme.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension SDSheetPresenter on SDSheet {
  Future<T?> show<T>(BuildContext context) => showSDSheet<T>(context, sheet: this);
}

/// Every sheet the same in both looks: the full screen width, rounded top corners, solid in the card colour (no glass, no gradient).
/// The field being typed in loses focus first, so closing the sheet never hands it the keyboard back.
/// [sheet] is an [SDSheet], or an app's widget that builds one with its own strings.
Future<T?> showSDSheet<T>(BuildContext context, {required Widget sheet}) {
  FocusManager.instance.primaryFocus?.unfocus();

  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: context.sdTheme.surface,
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    constraints: const BoxConstraints(maxWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(SDSpacingConstant.r24))),
    sheetAnimationStyle: AnimationStyle(duration: SDMotion.of(context, SDMotion.base)),
    builder: (BuildContext _) => sheet,
  );
}
