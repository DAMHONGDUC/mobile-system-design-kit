import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../surfaces/sd_glyph/sd_glyph.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// Bottom sheet container: rounded top, keyboard-aware, on the root navigator.
class SDSheet extends StatelessWidget {
  const SDSheet({super.key, required this.closeLabel, required this.child, this.title, this.heightFactor});

  /// The most of the screen's height a sheet may take (owner's rule); a taller body scrolls inside its own sheet.
  static const double maxHeightFactor = 0.8;

  /// The close button's tooltip, read out too; null leaves out the button and the grabber, for a sheet that must be answered.
  final String? closeLabel;

  /// Named here, the sheet's title clears the close button and stays put while [child] scrolls.
  final String? title;

  /// A share of the screen for a [child] that fills or scrolls by itself; null is as tall as the child.
  final double? heightFactor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final double screen = MediaQuery.sizeOf(context).height;
    final double? share = heightFactor;

    // The top bar of every sheet: a grabber over the content, and a close button at the right level with the sheet's title.
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: screen * maxHeightFactor),
        child: SafeArea(
          top: false,
          child: Stack(
            children: <Widget>[
              Padding(padding: EdgeInsets.fromLTRB(SDDimension.gutter, SDSpacingConstant.h24, SDDimension.gutter, SDDimension.bottomGap(context)),
                child: SizedBox(height: share == null ? null : screen * share, child: title == null ? child : _titled(theme)),
              ),
              if (closeLabel != null) ...<Widget>[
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _titled(SDTheme theme) {
    return Column(
      mainAxisSize: heightFactor == null ? MainAxisSize.min : MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: EdgeInsetsDirectional.only(end: closeLabel == null ? 0 : SDDimension.touchTarget),
          child: Semantics(header: true, child: Text(title!, style: SDTextStyle.title(theme))),
        ),
        SizedBox(height: SDSpacingConstant.h16),
        if (heightFactor == null) Flexible(child: child) else Expanded(child: child),
      ],
    );
  }
}

extension SDSheetPresenter on SDSheet {
  Future<T?> show<T>(BuildContext context) => showSDSheet<T>(context, sheet: this, dismissible: closeLabel != null);
}

/// Every sheet the same in both looks: the full screen width, rounded top corners, solid in the card colour (no glass, no gradient).
/// The field being typed in loses focus first, so closing the sheet never hands it the keyboard back.
/// [sheet] is an [SDSheet], or an app's widget that builds one with its own strings.
/// Off [dismissible], neither a drag, a tap outside nor the back gesture leaves it.
/// Off [draggable], only a drag does not: for a body that is itself dragged, such as a map or a model to turn.
Future<T?> showSDSheet<T>(BuildContext context, {required Widget sheet, bool dismissible = true, bool draggable = true}) {
  FocusManager.instance.primaryFocus?.unfocus();

  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    isDismissible: dismissible,
    enableDrag: dismissible && draggable,
    backgroundColor: context.sdTheme.surface,
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    constraints: const BoxConstraints(maxWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(SDSpacingConstant.r24))),
    sheetAnimationStyle: AnimationStyle(duration: SDMotion.of(context, SDMotion.base)),
    builder: (BuildContext _) {
      return PopScope(canPop: dismissible, child: sheet);
    },
  );
}
