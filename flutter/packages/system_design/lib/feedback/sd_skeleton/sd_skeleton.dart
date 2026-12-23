import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

/// A block where content is on its way, with a slow quiet sweep; it stays still under Reduce Motion.
class SDSkeleton extends StatefulWidget {
  const SDSkeleton({super.key, required this.height, this.width, this.radius});

  static const Duration sweep = Duration(milliseconds: 1400);

  /// How far the band moves from the block's colour towards the surface.
  static const double bandStrength = 0.6;

  final double height;

  /// Null fills the width given.
  final double? width;

  /// Corner radius; 8 unless the block stands for a card.
  final double? radius;

  @override
  State<SDSkeleton> createState() => _SDSkeletonState();
}

class _SDSkeletonState extends State<SDSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _sweep = AnimationController(vsync: this, duration: SDSkeleton.sweep);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SDMotion.reduced(context)) {
      _sweep.stop();
    } else if (!_sweep.isAnimating) {
      _sweep.repeat();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SDTheme theme = context.sdTheme;
    final bool still = SDMotion.reduced(context);
    final Color band = Color.lerp(theme.chip, theme.surface, SDSkeleton.bandStrength)!;

    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _sweep,
        child: SizedBox(height: widget.height, width: widget.width ?? double.infinity),
        builder: (BuildContext _, Widget? box) {
          return DecoratedBox(
            decoration: BoxDecoration(
              color: theme.chip,
              borderRadius: BorderRadius.circular(widget.radius ?? SDSpacingConstant.r8),
              gradient: still ? null : LinearGradient(colors: <Color>[theme.chip, band, theme.chip], transform: _SweepAcross(_sweep.value)),
            ),
            child: box,
          );
        },
      ),
    );
  }
}

/// Moves the band from off the left edge to off the right one, so the loop has no visible jump.
class _SweepAcross extends GradientTransform {
  const _SweepAcross(this.progress);

  final double progress;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) => Matrix4.translationValues(bounds.width * (progress * 2 - 1), 0, 0);
}
