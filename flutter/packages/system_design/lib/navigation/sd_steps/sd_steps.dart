import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// Numbered instructions, one line each: the number in a soft circle, then what to do.
class SDSteps extends StatelessWidget {
  const SDSteps(this.steps, {super.key});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final (int index, String step) in steps.indexed) ...<Widget>[
          if (index > 0) SizedBox(height: SDSpacingConstant.h12),
          _Step(number: index + 1, text: step),
        ],
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: SDSpacingConstant.w24,
          height: SDSpacingConstant.w24,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: theme.accentSoft, shape: BoxShape.circle),
          child: Text('$number', style: SDTextStyle.captionStrong(theme).copyWith(color: theme.primary)),
        ),
        SizedBox(width: SDSpacingConstant.w12),
        Expanded(child: Text(text, style: SDTextStyle.body(theme))),
      ],
    );
  }
}
