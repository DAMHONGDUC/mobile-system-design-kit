import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_text_style_v6/sd_text_style_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// Numbered instructions, one line each: the number in a soft circle, then what to do.
class SdStepsV6 extends StatelessWidget {
  const SdStepsV6(this.steps, {super.key});

  final List<String> steps;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      for (final (int index, String step) in steps.indexed) ...<Widget>[
        if (index > 0) SizedBox(height: SdSpacingConstant.h12),
        _Step(number: index + 1, text: step),
      ],
    ],
  );
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: SdSpacingConstant.w24,
          height: SdSpacingConstant.w24,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: theme.accentSoft, shape: BoxShape.circle),
          child: Text('$number', style: SdTextStyleV6.captionStrong(theme).copyWith(color: theme.primary)),
        ),
        SizedBox(width: SdSpacingConstant.w12),
        Expanded(child: Text(text, style: SdTextStyleV6.body(theme))),
      ],
    );
  }
}
