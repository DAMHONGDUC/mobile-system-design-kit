import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design/system_design.dart';

void main() {
  const SDFirstLetterFormatter formatter = SDFirstLetterFormatter();

  String format(String text) =>
      formatter.formatEditUpdate(TextEditingValue.empty, TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length))).text;

  test('the first letter is capitalised, Vietnamese included, the rest left as typed', () {
    expect(format('trà sữa'), 'Trà sữa');
    expect(format('đi chợ'), 'Đi chợ');
    expect(format('iPhone'), 'IPhone');
    expect(format('Đã có'), 'Đã có');
    expect(format('123 abc'), '123 abc');
    expect(format(''), '');
  });
}
