import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_button_v6/sd_button_v6.dart';
import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_icon_v6/sd_icon_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Where an empty state sits, which sets its look.
enum SdEmptyKindV6 {
  /// The whole body is empty: centred in the space left, icon above the text.
  page,

  /// One part of a scrolling screen is empty (a list under a header): icon above the text, with room above and below.
  section,

  /// Inside a card, in place of its rows: one muted line in the middle, no icon.
  inline,
}

/// The one "nothing here" UI, centred in the area its content would fill (in a scroll view, via [SdEmptyFillV6]).
/// [title] is read first; [body] explains or tells what to do; [actionLabel] names a button that fixes it (clear a filter).
class SdEmptyStateV6 extends StatelessWidget {
  const SdEmptyStateV6({super.key, required this.title, this.body, this.icon, this.kind = SdEmptyKindV6.section, this.actionLabel, this.onAction});

  final String title;
  final String? body;
  final IconData? icon;
  final SdEmptyKindV6 kind;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    if (kind == SdEmptyKindV6.inline) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: SdSpacingConstant.w20, vertical: SdSpacingConstant.h16),
        child: SizedBox(width: double.infinity, child: Text(title, textAlign: TextAlign.center, style: SdTextStyleV6.caption(theme))),
      );
    }

    final Widget content = Padding(
      padding: EdgeInsets.symmetric(horizontal: SdDimensionV6.gutter, vertical: SdSpacingConstant.h32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon case final IconData glyph) ...<Widget>[
            SdIconV6(glyph, size: SdIconSizeV6.large, color: theme.primary),
            SizedBox(height: SdSpacingConstant.h12),
          ],
          Text(title, textAlign: TextAlign.center, style: SdTextStyleV6.bodyStrong(theme)),
          if (body case final String text) ...<Widget>[
            SizedBox(height: SdSpacingConstant.h4),
            Text(text, textAlign: TextAlign.center, style: SdTextStyleV6.caption(theme)),
          ],
          if (actionLabel case final String label) ...<Widget>[
            SizedBox(height: SdSpacingConstant.h16),
            SdButtonV6(label: label, variant: SdButtonVariantV6.secondary, onPressed: onAction),
          ],
        ],
      ),
    );

    return kind == SdEmptyKindV6.page ? Center(child: SingleChildScrollView(child: content)) : SizedBox(width: double.infinity, child: content);
  }
}

/// [empty] as a sliver: it fills what is left of the scroll view, where the list would be, and sits in its middle.
class SdEmptyFillV6 extends StatelessWidget {
  const SdEmptyFillV6({super.key, required this.empty, this.clearance = 0});

  final SdEmptyStateV6 empty;

  /// Room kept under it for a floating button or bar; a padding around the sliver would not lift it.
  final double clearance;

  @override
  Widget build(BuildContext context) => SliverFillRemaining(hasScrollBody: false, child: Padding(padding: EdgeInsets.only(bottom: clearance), child: Center(child: empty)));
}
