part of 'sd_dev_wrapper.dart';

/// The strip itself: one rotated line of text on a slab, hung from the
/// top-right corner and running down the right edge.
class _SDDevWrapperTag extends StatelessWidget {
  const _SDDevWrapperTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(_SDDevWrapperConstant.radius),
        ),
        child: ColoredBox(
          color: _SDDevWrapperConstant.background,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _SDDevWrapperConstant.paddingCross,
              vertical: _SDDevWrapperConstant.paddingAlong,
            ),
            // Reads top-to-bottom, so the strip stays a strip: a horizontal
            // banner long enough to hold a version covers real UI.
            child: RotatedBox(
              quarterTurns: 1,
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                style: const TextStyle(
                  color: _SDDevWrapperConstant.foreground,
                  fontSize: _SDDevWrapperConstant.fontSize,
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: _SDDevWrapperConstant.letterSpacing,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What the strip is made of.
///
/// **Literal values on purpose**, and the one place in this package that is
/// allowed them: [SDDevWrapper] renders above the app's theme, where no token
/// exists yet, and a tag that borrows the app's colours is a tag that vanishes
/// when those colours are the bug.
final class _SDDevWrapperConstant {
  static const Color background = Color(0xE6D32F2F);
  static const Color foreground = Color(0xFFFFFFFF);
  static const double fontSize = 12;
  static const double letterSpacing = 0.8;
  static const double paddingAlong = 8;
  static const double paddingCross = 4;
  static const double radius = 4;
  static const String separator = ' · ';
}
