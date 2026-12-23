import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design/system_design.dart';

const SDTheme hostTheme = HostTheme();

/// A host app's palette: it extends the kit's theme to add colours of its own.
final class HostTheme extends SDTheme {
  const HostTheme()
    : super(
        background: const Color(0xFFFFFFFF),
        surface: const Color(0xFFFFFFFF),
        ink: const Color(0xFF101010),
        muted: const Color(0xFF606060),
        faint: const Color(0xFF808080),
        hint: const Color(0xFFA0A0A0),
        line: const Color(0xFFE0E0E0),
        track: const Color(0xFFD8D8D8),
        segment: const Color(0xFFD0D0D0),
        segmentOn: const Color(0xFFFFFFFF),
        chip: const Color(0xFFE8E8E8),
        primary: const Color(0xFF0044CC),
        onPrimary: const Color(0xFFFFFFFF),
        accentSoft: const Color(0xFFDDE6FF),
        success: const Color(0xFF008844),
        successSoft: const Color(0xFFDDF5E8),
        warning: const Color(0xFFAA6600),
        danger: const Color(0xFFBB2211),
        glassLight: const Color(0xFFFFFFFF),
      );
}

Future<void> pumpHost(WidgetTester tester, Widget child, {SDStyle style = SDStyle.classic}) => tester.pumpWidget(
  ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (BuildContext context, Widget? _) {
      return MaterialApp(
        theme: ThemeData(extensions: <ThemeExtension<dynamic>>[hostTheme, SDLook(style)]),
        home: Scaffold(body: Center(child: child)),
      );
    },
  ),
);

