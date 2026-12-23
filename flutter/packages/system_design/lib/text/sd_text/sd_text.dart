import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// The steps of the type scale, one per style of [SDTextStyle].
enum SDTextKind { display, title, body, bodyStrong, amount, caption, captionStrong, note }

/// Text at a step of the type scale, in that step's colour unless [color] is given.
class SDText extends StatelessWidget {
  const SDText(this.text, {super.key, this.kind = SDTextKind.body, this.color, this.maxLines, this.align});

  final String text;
  final SDTextKind kind;
  final Color? color;

  /// Past this many lines the text ends in an ellipsis; null wraps freely.
  final int? maxLines;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final TextStyle style = switch (kind) {
      SDTextKind.display => SDTextStyle.display(theme),
      SDTextKind.title => SDTextStyle.title(theme),
      SDTextKind.body => SDTextStyle.body(theme),
      SDTextKind.bodyStrong => SDTextStyle.bodyStrong(theme),
      SDTextKind.amount => SDTextStyle.amount(theme),
      SDTextKind.caption => SDTextStyle.caption(theme),
      SDTextKind.captionStrong => SDTextStyle.captionStrong(theme),
      SDTextKind.note => SDTextStyle.note(theme),
    };

    return Text(
      text,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      textAlign: align,
      style: color == null ? style : style.copyWith(color: color),
    );
  }
}
