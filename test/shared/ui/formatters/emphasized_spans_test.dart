import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/formatters/emphasized_spans.dart';

const _bold = TextStyle(fontWeight: FontWeight.w600);

/// The texts of [spans], each with whether it stands out.
List<(String?, bool)> _parts(List<TextSpan> spans) => [
  for (final span in spans) (span.text, span.style == _bold),
];

void main() {
  test('the part stands out wherever the sentence has it', () {
    expect(_parts(emphasizedSpans('Razem 8 h, 100% celu.', '8 h', _bold)), [
      ('Razem ', false),
      ('8 h', true),
      (', 100% celu.', false),
    ]);
    expect(_parts(emphasizedSpans('8 h in total', '8 h', _bold)), [
      ('8 h', true),
      (' in total', false),
    ]);
    expect(_parts(emphasizedSpans('asleep in 14:57', '14:57', _bold)), [
      ('asleep in ', false),
      ('14:57', true),
    ]);
  });

  test('only its first place stands out', () {
    expect(_parts(emphasizedSpans('8 h of 8 h', '8 h', _bold)), [
      ('8 h', true),
      (' of 8 h', false),
    ]);
  });

  test('a sentence without the part stays whole', () {
    expect(_parts(emphasizedSpans('Razem', '8 h', _bold)), [('Razem', false)]);
    expect(_parts(emphasizedSpans('Razem', '', _bold)), [('Razem', false)]);
  });
}
