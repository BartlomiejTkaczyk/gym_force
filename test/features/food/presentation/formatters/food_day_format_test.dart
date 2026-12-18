import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/food/presentation/formatters/food_day_format.dart';

void main() {
  test('a decimal comma in Polish, a point in English', () {
    expect(formatDecimal(1.25, 'pl'), '1,25');
    expect(formatDecimal(1.25, 'en'), '1.25');
    expect(formatDecimal(2, 'pl'), '2');
    expect(formatDecimal(1.256, 'en'), '1.26');
  });

  test('a whole number is grouped only from 10 000 up', () {
    expect(formatWhole(2200, 'pl'), '2200');
    expect(formatWhole(9999.6, 'en'), '10000');
    expect(formatWhole(12500, 'pl'), '12\u00a0500');
    expect(formatWhole(12500, 'en'), '12,500');
  });

  test('millilitres as litres', () {
    expect(formatLitersAmount(1250, 'pl'), '1,25');
    expect(formatLitersAmount(2000, 'en'), '2');
    expect(formatLitersAmount(500, 'de'), '0,5');
  });
}
