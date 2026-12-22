import 'package:material_ui/material_ui.dart';

import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A hairline across the card's whole width, between rows or parts of one card. It takes exactly the space it draws.
/// [indent] starts it later, as under a list row's text rather than its icon.
class SdDividerV6 extends StatelessWidget {
  const SdDividerV6({super.key, this.indent = 0});

  final double indent;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsetsDirectional.only(start: indent),
        child: SizedBox(
          height: SdDimensionV6.hairline,
          width: double.infinity,
          child: ColoredBox(color: context.sdTheme6.line),
        ),
      );
}
