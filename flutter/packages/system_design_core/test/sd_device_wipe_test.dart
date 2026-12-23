import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_core/common.dart';

/// **One wipe, and the two guards that run it agree on what it does.**
///
/// A reinstall and an environment change are detected completely differently
/// and then have to do the same thing: sign out, drop the caches, empty the
/// stores, each step guarded so the one that fails does not cost the app the
/// steps after it. Written twice, it drifted twice.
const String _logTag = 'Fresh Install';

SDDeviceWipeStep _step(String name, List<String> ran) =>
    SDDeviceWipeStep(name: name, run: () async => ran.add(name));

void main() {
  setUp(() => SDLogger.enabled = false);

  group('SDDeviceWipe', () {
    test('runs every step in the order it was given', () async {
      final List<String> ran = <String>[];

      await SDDeviceWipe.run(
        logTag: _logTag,
        reason: 'Reinstall',
        steps: <SDDeviceWipeStep>[
          _step('first', ran),
          _step('second', ran),
          _step('third', ran),
        ],
      );

      expect(ran, <String>['first', 'second', 'third']);
    });

    test('a step that throws does not cost the steps after it', () async {
      final List<String> ran = <String>[];

      await SDDeviceWipe.run(
        logTag: _logTag,
        reason: 'Environment changed',
        steps: <SDDeviceWipeStep>[
          SDDeviceWipeStep(
            name: 'throws',
            run: () async => throw StateError('no Firebase app'),
          ),
          _step('after', ran),
        ],
      );

      expect(ran, <String>['after']);
    });

    test('a step whose `when` is false is skipped', () async {
      final List<String> ran = <String>[];

      await SDDeviceWipe.run(
        logTag: _logTag,
        reason: 'Environment changed',
        steps: <SDDeviceWipeStep>[
          SDDeviceWipeStep(
            name: 'skipped',
            when: () => false,
            run: () async => ran.add('skipped'),
          ),
          _step('after', ran),
        ],
      );

      expect(ran, <String>['after']);
    });

    test('a halting step stops the wipe and rethrows', () async {
      // What the reinstall row relies on: a device-scoped store that could
      // not be emptied must leave the stamp unwritten, so the next launch
      // tries again rather than trusting a store that is still full.
      final List<String> ran = <String>[];

      await expectLater(
        SDDeviceWipe.run(
          logTag: _logTag,
          reason: 'Reinstall',
          steps: <SDDeviceWipeStep>[
            SDDeviceWipeStep(
              name: 'halts',
              onFailure: SDDeviceWipeFailure.halt,
              run: () async => throw StateError('keychain unavailable'),
            ),
            _step('never', ran),
          ],
        ),
        throwsStateError,
      );

      expect(ran, isEmpty);
    });
  });
}
