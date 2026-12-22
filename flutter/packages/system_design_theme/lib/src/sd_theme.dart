import 'package:material_ui/material_ui.dart';

/// The colours and font the components paint with, one instance per brightness. The app owns the values and registers it on
/// `ThemeData.extensions`; its own palette may extend this class to add colours of its domain.
class SDTheme extends ThemeExtension<SDTheme> {
  const SDTheme({
    required this.background,
    required this.surface,
    required this.ink,
    required this.muted,
    required this.faint,
    required this.hint,
    required this.line,
    required this.track,
    required this.segment,
    required this.segmentOn,
    required this.chip,
    required this.primary,
    required this.onPrimary,
    required this.accentSoft,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.danger,
    required this.glassLight,
    this.fontFamily,
  });

  /// Faded rows: hidden items and options that do not count; their label still says why.
  static const double disabledOpacity = 0.5;

  /// A soft wash of a colour behind its icon.
  static const double washOpacity = 0.12;

  /// The faint tint of a card marked with a tone: enough to tell two apart, never read as colour.
  static const double toneWashOpacity = 0.04;

  /// A label's surface over a photo: dense enough for its text on any picture.
  static const double onMediaOpacity = 0.88;

  /// The deeper tint of that card while its field is typed in, over its resting wash.
  static const double toneFocusOpacity = 0.12;

  /// Over a screen that is held while something runs: as dark as the platform's own behind a dialog.
  static const Color veil = Color(0x8A000000);

  final Color background;
  final Color surface;
  final Color ink;
  final Color muted;
  final Color faint;

  /// A text field's placeholder: a step further from the ink than [faint], so it never reads as typed text.
  final Color hint;
  final Color line;
  final Color track;
  final Color segment;
  final Color segmentOn;
  final Color chip;
  final Color primary;
  final Color onPrimary;
  final Color accentSoft;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color danger;

  /// The light Liquid Glass catches: its edge, its shine and the lens over the selected tab.
  final Color glassLight;

  /// The font of every text style; null keeps the platform's.
  final String? fontFamily;

  bool get _light => background.computeLuminance() > 0.5;

  /// The faint wash over a card, row or tile while it is pressed, for an app that turns the ripple off.
  Color get pressed => ink.withValues(alpha: 0.04);

  /// A card's surface faintly washed with [tone].
  Color toneWash(Color tone) => Color.alphaBlend(tone.withValues(alpha: toneWashOpacity), surface);

  /// Liquid Glass: the tint over the blur, the bright edge and the top-left shine.
  Color get glassTint => surface.withValues(alpha: _light ? 0.55 : 0.6);

  /// A glass track on the page itself (segmented control): dense enough that the selection shows on a white page.
  Color get glassTrack => segment.withValues(alpha: 0.85);

  /// The tab bar: clearer glass, so the list scrolling under it shows through.
  Color get glassClear => surface.withValues(alpha: _light ? 0.32 : 0.4);

  /// The lens over the selected tab.
  Color get glassLens => glassLight.withValues(alpha: _light ? 0.7 : 0.14);

  /// A brand-tinted glass action, such as the round button beside the tab bar.
  Color get glassProminent => primary.withValues(alpha: 0.88);

  Color get glassEdge => glassLight.withValues(alpha: _light ? 0.75 : 0.16);

  Color get glassShine => glassLight.withValues(alpha: _light ? 0.5 : 0.1);

  @override
  SDTheme copyWith() => this;

  @override
  SDTheme lerp(covariant SDTheme? other, double t) {
    if (other == null) return this;

    return SDTheme(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      faint: Color.lerp(faint, other.faint, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      line: Color.lerp(line, other.line, t)!,
      track: Color.lerp(track, other.track, t)!,
      segment: Color.lerp(segment, other.segment, t)!,
      segmentOn: Color.lerp(segmentOn, other.segmentOn, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      glassLight: Color.lerp(glassLight, other.glassLight, t)!,
      fontFamily: t < 0.5 ? fontFamily : other.fontFamily,
    );
  }
}

extension SDThemeContext on BuildContext {
  SDTheme get sdTheme {
    final SDTheme? theme = Theme.of(this).extension<SDTheme>();

    assert(theme != null, 'Register an SDTheme on ThemeData.extensions; a widget test pumps the theme of the app too.');

    return theme!;
  }
}
