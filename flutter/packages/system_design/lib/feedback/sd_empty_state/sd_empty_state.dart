import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../../buttons/sd_button/sd_button.dart';
import '../../surfaces/sd_icon/sd_icon.dart';

/// Where an empty state sits, which sets its look.
enum SDEmptyKind {
  /// The whole body is empty: centred in the space left, icon above the text.
  page,

  /// One part of a scrolling screen is empty (a list under a header): icon above the text, with room above and below.
  section,

  /// Inside a card, in place of its rows: one muted line in the middle, no icon.
  inline,
}

/// The one "nothing here" UI, centred in the area its content would fill (in a scroll view, via [SDEmptyFill]).
/// [title] is read first; [body] explains or tells what to do; [actionLabel] names a button that fixes it (clear a filter).
class SDEmptyState extends StatelessWidget {
  const SDEmptyState({super.key, required this.title, this.body, this.icon, this.kind = SDEmptyKind.section, this.actionLabel, this.onAction});

  final String title;
  final String? body;
  final IconData? icon;
  final SDEmptyKind kind;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    if (kind == SDEmptyKind.inline) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: SDSpacingConstant.w20, vertical: SDSpacingConstant.h16),
        child: SizedBox(width: double.infinity, child: Text(title, textAlign: TextAlign.center, style: SDTextStyle.caption(theme))),
      );
    }

    final Widget content = Padding(
      padding: EdgeInsets.symmetric(horizontal: SDDimension.gutter, vertical: SDSpacingConstant.h32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon case final IconData glyph) ...<Widget>[
            SDIcon(glyph, size: SDIconSize.large, color: theme.primary),
            SizedBox(height: SDSpacingConstant.h12),
          ],
          Text(title, textAlign: TextAlign.center, style: SDTextStyle.bodyStrong(theme)),
          if (body case final String text) ...<Widget>[
            SizedBox(height: SDSpacingConstant.h4),
            Text(text, textAlign: TextAlign.center, style: SDTextStyle.caption(theme)),
          ],
          if (actionLabel case final String label) ...<Widget>[
            SizedBox(height: SDSpacingConstant.h16),
            SDButton(label: label, variant: SDButtonVariant.secondary, onPressed: onAction),
          ],
        ],
      ),
    );

    return kind == SDEmptyKind.page ? Center(child: SingleChildScrollView(child: content)) : SizedBox(width: double.infinity, child: content);
  }
}

/// [empty] as a sliver: it fills what is left of the scroll view, where the list would be, and sits in its middle.
class SDEmptyFill extends StatelessWidget {
  const SDEmptyFill({super.key, required this.empty, this.clearance = 0});

  final SDEmptyState empty;

  /// Room kept under it for a floating button or bar; a padding around the sliver would not lift it.
  final double clearance;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(hasScrollBody: false, child: Padding(padding: EdgeInsets.only(bottom: clearance), child: Center(child: empty)));
  }
}
