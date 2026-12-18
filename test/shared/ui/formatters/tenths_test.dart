import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/formatters/tenths.dart';

void main() {
  test('a decimal comma in Polish, a point in English', () {
    expect(formatTenths(713, 'pl'), '71,3');
    expect(formatTenths(713, 'en'), '71.3');
    expect(formatTenths(5, 'pl'), '0,5');
  });

  test('no decimal part for a whole number', () {
    expect(formatTenths(720, 'pl'), '72');
    expect(formatTenths(720, 'en'), '72');
  });

  test('takes either separator, whatever the language', () {
    expect(parseTenths('71,3'), 713);
    expect(parseTenths('71.3'), 713);
    expect(parseTenths('72'), 720);
    expect(parseTenths('7,25'), isNull);
  });
}
