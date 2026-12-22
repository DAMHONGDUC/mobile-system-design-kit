import 'package:material_ui/material_ui.dart' show BuildContext, MediaQuery, MediaQueryData, View;
import 'package:system_design_core/core.dart';

/// The measures v6's widgets agree on, named by what they are for. Raw steps are [SdSpacingConstant]'s.
final class SdDimensionV6 {
  /// Screen gutter: the one horizontal padding every scroll view applies.
  static double get gutter => SdSpacingConstant.w20;

  /// Between buttons, side by side or stacked (owner's rule).
  static double get actionGap => SdSpacingConstant.w20;

  /// Minimum tap target on both platforms.
  static double get touchTarget => SdSpacingConstant.r44;

  /// One pill of a segmented control; with the track's 4 on each side the control is 48 tall.
  static double get segmentHeight => SdSpacingConstant.r40;

  /// The pill at the top of every sheet.
  static double get sheetGrabberWidth => SdSpacingConstant.w36;

  /// Height of one settings / form row.
  static double get rowHeight => SdSpacingConstant.h52;

  /// Primary action button height.
  static double get buttonHeight => SdSpacingConstant.h48;

  /// Outline of a secondary button.
  static const double stroke = 1.5;

  /// Divider weight: one device pixel on a 2x screen, lighter than any content line.
  static const double hairline = 0.5;

  /// Gap between the safe area and anything pinned to the bottom: the tab bar, bottom actions, a sheet's buttons (owner's rule).
  static double get bottomEdge => SdSpacingConstant.h4;

  /// Gap between a sheet's buttons and the keyboard while it is open; the safe area is gone then, so 4 would touch it.
  static double get keyboardGap => SdSpacingConstant.h16;

  /// [bottomEdge], or [keyboardGap] while the keyboard is up.
  static double bottomGap(BuildContext context) => MediaQuery.viewInsetsOf(context).bottom > 0 ? keyboardGap : bottomEdge;

  /// The floating tab bar's height; it sits right on the safe area, no extra gap (owner's rule).
  static double get navHeight => SdSpacingConstant.h50;

  /// The round button inside the bar, and the one floating over a list.
  static double get navAddButton => SdSpacingConstant.r44;

  /// Space a scroll view leaves at its end so the last row sits clear of the floating bar.
  /// The home indicator inset is read from the view: a shell's Scaffold zeroes it for its body.
  static double navClearance(BuildContext context) =>
      MediaQueryData.fromView(View.of(context)).viewPadding.bottom + navHeight + SdSpacingConstant.h24;

  /// Round icon or avatar at the start of a list row.
  static double get rowIcon => SdSpacingConstant.r40;

  /// The circle behind the one icon a page is about.
  static double get heroCircle => SdSpacingConstant.r100;
}
