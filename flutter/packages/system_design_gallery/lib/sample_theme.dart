import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

/// Copies of two apps' colours, to see that a component holds in more than one palette. The apps own the real ones.
enum SamplePalette {
  orange('Orange'),
  green('Green');

  const SamplePalette(this.label);

  final String label;

  SDTheme theme(Brightness brightness, {String? fontFamily}) => switch ((this, brightness)) {
    (SamplePalette.orange, Brightness.light) => _light(const Color(0xFFFFFFFF), const Color(0xFFC2410C), const Color(0xFFFCEDE3), fontFamily),
    (SamplePalette.orange, Brightness.dark) => _dark(const Color(0xFF0B0D10), const Color(0xFFF2884B), const Color(0xFF3A2416), fontFamily),
    (SamplePalette.green, Brightness.light) => _light(const Color(0xFFF3F5F3), const Color(0xFF0F6B4F), const Color(0xFFDFF2E9), fontFamily),
    (SamplePalette.green, Brightness.dark) => _dark(const Color(0xFF0F1011), const Color(0xFF74D6B0), const Color(0xFF123F31), fontFamily),
  };

  static SDTheme _light(Color background, Color primary, Color soft, String? font) => SDTheme(
    background: background,
    surface: const Color(0xFFFFFFFF),
    ink: const Color(0xFF111418),
    muted: const Color(0xFF646B76),
    faint: const Color(0xFF8B919B),
    hint: const Color(0xFFAEB3BA),
    line: const Color(0xFFEFEFEA),
    track: const Color(0xFFE6E7E1),
    segment: const Color(0xFFE4E5DF),
    segmentOn: const Color(0xFFFFFFFF),
    chip: const Color(0xFFE9EAE5),
    primary: primary,
    onPrimary: const Color(0xFFFFFFFF),
    accentSoft: soft,
    success: const Color(0xFF12805C),
    successSoft: const Color(0xFFE7F4EE),
    warning: const Color(0xFFA35A06),
    danger: const Color(0xFFB42318),
    glassLight: const Color(0xFFFFFFFF),
    fontFamily: font,
  );

  static SDTheme _dark(Color background, Color primary, Color soft, String? font) => SDTheme(
    background: background,
    surface: const Color(0xFF1C1F25),
    ink: const Color(0xFFF2F3F0),
    muted: const Color(0xFF9AA1AB),
    faint: const Color(0xFF7F8690),
    hint: const Color(0xFF5C626B),
    line: const Color(0xFF2A2E35),
    track: const Color(0xFF2A2E35),
    segment: const Color(0xFF24282E),
    segmentOn: const Color(0xFF33383F),
    chip: const Color(0xFF24282E),
    primary: primary,
    onPrimary: const Color(0xFF111418),
    accentSoft: soft,
    success: const Color(0xFF4CC79A),
    successSoft: const Color(0xFF15302A),
    warning: const Color(0xFFF2C55C),
    danger: const Color(0xFFF97066),
    glassLight: const Color(0xFFFFFFFF),
    fontFamily: font,
  );
}

ThemeData sampleThemeData(SDTheme theme, Brightness brightness, SDStyle style) => ThemeData(
  // Platform controls take what the components do not set, such as a switch's thumb, from the scheme.
  colorScheme: ColorScheme.fromSeed(seedColor: theme.primary, brightness: brightness).copyWith(primary: theme.primary, onPrimary: theme.onPrimary, surface: theme.surface, onSurface: theme.ink, error: theme.danger),
  scaffoldBackgroundColor: theme.background,
  fontFamily: theme.fontFamily,
  extensions: <ThemeExtension<dynamic>>[theme, SDLook(style)],
);
