import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:system_design_core/core.dart';

import '../sd_look_v6/sd_look_v6.dart';
import '../sd_theme_v6/sd_theme_v6.dart';

/// A Liquid Glass surface (iOS 26+): what lies behind blurs and turns more vivid through a light tint,
/// with an edge that catches the light top-left. [tint] replaces the plain tint, e.g. for a prominent button.
class SdGlassV6 extends StatelessWidget {
  const SdGlassV6({super.key, required this.borderRadius, required this.child, this.tint, this.shine = true});

  final BorderRadius borderRadius;
  final Widget child;
  final Color? tint;

  /// The top-left shine and the fading rim. Off on buttons: they stay flat, no gradient (owner's rule).
  final bool shine;

  @override
  Widget build(BuildContext context) {
    final SdThemeV6 theme = context.sdTheme6;

    // Flat: glass never casts a shadow (owner's rule: nothing hovers); its edge sets it apart.
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.compose(
          outer: ColorFilter.matrix(SdLookV6.saturate(SdLookV6.glassVibrancy)),
          inner: ImageFilter.blur(sigmaX: SdLookV6.glassBlur, sigmaY: SdLookV6.glassBlur),
        ),
        child: CustomPaint(
          foregroundPainter: _GlassEdge(radius: borderRadius, light: theme.glassEdge, width: SdSpacingConstant.h2 / 2, fade: shine),
          child: DecoratedBox(
            decoration: BoxDecoration(color: tint ?? theme.glassTint, borderRadius: borderRadius),
            child: shine
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: borderRadius,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.center,
                        colors: <Color>[theme.glassShine, theme.glassShine.withValues(alpha: 0)],
                      ),
                    ),
                    child: child,
                  )
                : child,
          ),
        ),
      ),
    );
  }
}

/// The rim: bright where the light comes from (top-left), fading to a faint line bottom-right; one even line when [fade] is off.
class _GlassEdge extends CustomPainter {
  const _GlassEdge({required this.radius, required this.light, required this.width, required this.fade});

  final BorderRadius radius;
  final Color light;
  final double width;
  final bool fade;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect bounds = Offset.zero & size;
    final Paint rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..color = light;
    if (fade) {
      rim.shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          light,
          light.withValues(alpha: light.a * SdLookV6.glassRimFade),
          light,
        ],
        stops: const <double>[0, 0.6, 1],
      ).createShader(bounds);
    }

    canvas.drawRRect(radius.toRRect(bounds).deflate(width / 2), rim);
  }

  @override
  bool shouldRepaint(_GlassEdge old) => old.radius != radius || old.light != light || old.width != width || old.fade != fade;
}
