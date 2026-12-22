import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A hairline across the card's whole width, between rows or parts of one card. It takes exactly the space it draws.
/// [indent] starts it later, as under a list row's text rather than its icon.
class SDDivider extends StatelessWidget {
  const SDDivider({super.key, this.indent = 0});

  final double indent;

  @override
  Widget build(BuildContext context) {
        return Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: SizedBox(
            height: SDDimension.hairline,
            width: double.infinity,
            child: ColoredBox(color: context.sdTheme.line),
          ),
        );
      }
}
