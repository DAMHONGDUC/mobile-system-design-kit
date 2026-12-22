import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_button_v6/sd_button_v6.dart';
import '../sd_dimension_v6/sd_dimension_v6.dart';
import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Yes / no question before something that cannot be undone.
class SdConfirmDialogV6 extends StatelessWidget {
  const SdConfirmDialogV6({super.key, required this.title, required this.body, required this.confirmLabel, required this.cancelLabel});

  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Dialog(
      backgroundColor: theme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(SdSpacingConstant.r24)),
      child: Padding(
        padding: EdgeInsets.all(SdSpacingConstant.w24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title, style: SdTextStyleV6.title(theme)),
            SizedBox(height: SdSpacingConstant.h8),
            Text(body, style: SdTextStyleV6.body(theme).copyWith(color: theme.muted)),
            SizedBox(height: SdSpacingConstant.h24),
            SdButtonV6(label: confirmLabel, variant: SdButtonVariantV6.danger, onPressed: () => Navigator.of(context).pop(true)),
            SizedBox(height: SdDimensionV6.actionGap),
            SdButtonV6(label: cancelLabel, variant: SdButtonVariantV6.secondary, onPressed: () => Navigator.of(context).pop(false)),
          ],
        ),
      ),
    );
  }
}

extension SdConfirmDialogPresenterV6 on SdConfirmDialogV6 {
  Future<bool> show(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(context: context, useRootNavigator: true, builder: (BuildContext _) => this);

    return confirmed ?? false;
  }
}
