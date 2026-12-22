import 'package:material_ui/material_ui.dart' show BuildContext, MediaQuery, MediaQueryData, View;
import 'package:system_design_core/core.dart';

/// The measures the components agree on, named by what they are for. Raw steps are [SDSpacingConstant]'s.
final class SDDimension {
  /// Screen gutter: the one horizontal padding every scroll view applies.
  static double get gutter => SDSpacingConstant.w20;

  /// Between buttons, side by side or stacked (owner's rule).
  static double get actionGap => SDSpacingConstant.w20;

  /// Minimum tap target on both platforms.
  static double get touchTarget => SDSpacingConstant.r44;

  /// One pill of a segmented control.
  static double get segmentHeight => SDSpacingConstant.r40;

  /// The whole segmented control, its track included, for a header that keeps room for one.
  static double get segmentedHeight => segmentHeight + segmentTrack * 2;

  /// The track showing on each side of the pills.
  static double get segmentTrack => SDSpacingConstant.w4;

  /// The pill at the top of every sheet.
  static double get sheetGrabberWidth => SDSpacingConstant.w36;

  /// Height of one settings / form row.
  static double get rowHeight => SDSpacingConstant.h52;

  /// Primary action button height.
  static double get buttonHeight => SDSpacingConstant.h48;

  /// The square a company's logo is drawn in on its sign-in button.
  static double get socialLogo => SDSpacingConstant.r24;

  /// Outline of a secondary button.
  static const double stroke = 1.5;

  /// Divider weight: one device pixel on a 2x screen, lighter than any content line.
  static const double hairline = 0.5;

  /// Gap between the safe area and anything pinned to the bottom: the tab bar, bottom actions, a sheet's buttons (owner's rule).
  static double get bottomEdge => SDSpacingConstant.h4;

  /// Gap between a sheet's buttons and the keyboard while it is open; the safe area is gone then, so 4 would touch it.
  static double get keyboardGap => SDSpacingConstant.h16;

  /// [bottomEdge], or [keyboardGap] while the keyboard is up.
  static double bottomGap(BuildContext context) => MediaQuery.viewInsetsOf(context).bottom > 0 ? keyboardGap : bottomEdge;

  /// The floating tab bar's height; it sits right on the safe area, no extra gap (owner's rule).
  static double get navHeight => SDSpacingConstant.h50;

  /// The round button inside the bar, and the one floating over a list.
  static double get navAddButton => SDSpacingConstant.r44;

  static const double navPanelShare = 5;

  /// Space a scroll view leaves at its end so the last row sits clear of the floating bar.
  /// The home indicator inset is read from the view: a shell's Scaffold zeroes it for its body.
  /// Beside a tablet's panel there is no bar, so its height is given back to the list.
  static double navClearance(BuildContext context) =>
      MediaQueryData.fromView(View.of(context)).viewPadding.bottom + (SDNavPanelScope.of(context) == null ? navHeight : 0) + SDSpacingConstant.h24;

  /// The widest a panel gets, in window points; an ordinary screen has no ceiling (docs/guides/RESPONSIVE.md).
  static const double panelMaxWidth = 800;

  /// The tabs' panel down the side of a tablet: a fifth of the window, in its own points.
  static double navPanelWidth(BuildContext context) => MediaQuery.sizeOf(context).width / navPanelShare;

  /// Round icon or avatar at the start of a list row.
  static double get rowIcon => SDSpacingConstant.r40;

  /// The circle behind the one icon a page is about.
  static double get heroCircle => SDSpacingConstant.r100;
}
