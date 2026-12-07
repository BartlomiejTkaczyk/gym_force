/// Whole numbers from [min] to [max], changed in steps of [step], e.g. a
/// sleep goal from 240 to 720 minutes in steps of 15.
class SteppedRange {
  const SteppedRange({required this.min, required this.max, this.step = 1})
    : assert(min <= max, 'min must not be above max'),
      assert(step > 0, 'step must be positive');

  final int min;
  final int max;
  final int step;

  /// Whether [value] is in the range.
  bool contains(int value) => value >= min && value <= max;

  /// [value] moved into the range.
  int clamp(int value) => value.clamp(min, max);

  /// Whether one step down from [value] stays in the range.
  bool canDecrease(int value) => value - step >= min;

  /// Whether one step up from [value] stays in the range.
  bool canIncrease(int value) => value + step <= max;
}
