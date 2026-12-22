import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_core/core/sd_breakpoint.dart';

void main() {
  group('SDBreakpointConstant.of', () {
    test('every phone is compact', () {
      expect(SDBreakpointConstant.of(320), SDBreakpoint.compact);
      expect(SDBreakpointConstant.of(390), SDBreakpoint.compact);
      expect(SDBreakpointConstant.of(440), SDBreakpoint.compact);
    });

    test('a tablet held upright is medium', () {
      expect(SDBreakpointConstant.of(744), SDBreakpoint.medium);
      expect(SDBreakpointConstant.of(834), SDBreakpoint.medium);
    });

    test('a tablet on its side is expanded', () {
      expect(SDBreakpointConstant.of(1024), SDBreakpoint.expanded);
      expect(SDBreakpointConstant.of(1366), SDBreakpoint.expanded);
    });

    test('isWide is false only for a phone', () {
      expect(SDBreakpoint.compact.isWide, isFalse);
      expect(SDBreakpoint.medium.isWide, isTrue);
      expect(SDBreakpoint.expanded.isWide, isTrue);
    });
  });
}
