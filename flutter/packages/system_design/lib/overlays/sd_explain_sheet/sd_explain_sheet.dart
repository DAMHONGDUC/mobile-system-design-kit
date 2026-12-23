import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A titled explanation in a bottom sheet; a long one scrolls inside the sheet's 80% height.
class SDExplainSheet extends StatelessWidget {
  const SDExplainSheet({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Clear of the sheet's close button at the right.
        Padding(
          padding: EdgeInsets.only(right: SDSpacingConstant.w24 + SDSpacingConstant.w16),
          child: Text(title, style: SDTextStyle.title(theme)),
        ),
        SizedBox(height: SDSpacingConstant.h12),
        Flexible(child: SingleChildScrollView(child: Text(message, style: SDTextStyle.body(theme)))),
        SizedBox(height: SDSpacingConstant.h8),
      ],
    );
  }
}
