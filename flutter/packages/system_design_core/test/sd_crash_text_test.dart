import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_core/common.dart';

void main() {
  test('a database error keeps its code and loses the statement and its values', () {
    const String error = 'SqliteException(2067): while executing, UNIQUE constraint failed\n  Causing statement: INSERT INTO t VALUES (?), parameters: 50000, coffee';

    expect(SDCrashText.of(StateError(error)), 'Bad state: SqliteException(2067): while executing, UNIQUE constraint failed');
  });

  test('text that did not parse and an email are left out', () {
    expect(SDCrashText.of(const FormatException('Invalid number', 'my secret note')), 'FormatException: Invalid number');
    expect(SDCrashText.of(ArgumentError('no account for an.b@example.com here')), 'Invalid argument(s): no account for <email> here');
  });

  test('a long text is cut, and an empty one falls back to its type', () {
    expect(SDCrashText.of(StateError('x' * 2000)).length, SDCrashText.maxLength);
    expect(SDCrashText.of(''), 'String');
  });
}
