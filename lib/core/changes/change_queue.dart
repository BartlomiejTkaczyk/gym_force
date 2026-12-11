import 'package:health_force_mockup/core/result/result.dart';

/// Stores the changes of one value, such as a settings screen or the water
/// of a day, one after another.
///
/// Each change is made again to the value as last stored, not to the value
/// on screen, so a change that failed to store never goes to the database
/// with a later one. A change should therefore set only what the user
/// changed, e.g. `(settings) => settings.withCalories(kcal)`, and be safe to
/// make more than once.
///
/// The value on screen is the stored one with the changes still waiting
/// made to it, so quick changes build on each other. When one fails, the
/// screen drops it and keeps the others.
final class ChangeQueue<T extends Object> {
  /// `show` gets the value to show each time it changes.
  ChangeQueue({required this._show});

  final void Function(T value) _show;

  /// The value as last stored; null before it is read.
  T? _stored;
  final _waiting = <_Change<T>>[];
  Future<void> _previous = Future.value();

  /// Takes [value] as read from the database and gives back the value to
  /// show.
  ///
  /// While changes are being stored, [value] is not taken: a read may come
  /// a moment after a later change was stored and would undo it. The
  /// stored value is then known from the changes themselves.
  T read(T value) {
    if (_waiting.isEmpty) _stored = value;
    return _shown(_stored!);
  }

  /// Shows [change] at once and stores it after the changes before it:
  /// [store] gets the value as last stored with [change] made to it.
  ///
  /// With [showAtOnce] false the change is shown only once stored, e.g. a
  /// new photo, whose picture can be read only then. Nothing is stored
  /// before the value is read or when [change] changes nothing.
  Future<Result<void>> add(
    T Function(T value) change, {
    required Future<Result<void>> Function(T changed) store,
    bool showAtOnce = true,
  }) {
    final stored = _stored;
    if (stored == null) return Future.value(const Ok(null));

    final waiting = _Change(change, showAtOnce: showAtOnce);
    _waiting.add(waiting);
    if (showAtOnce) _show(_shown(stored));

    final result = _previous.then((_) => _store(waiting, store));
    // The next change waits for this one, whether it is stored or not.
    _previous = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Future<Result<void>> _store(
    _Change<T> waiting,
    Future<Result<void>> Function(T changed) store,
  ) async {
    final before = _stored!;
    final changed = waiting.change(before);
    Result<void> result = const Ok(null);
    try {
      if (changed != before) result = await store(changed);
      if (result is Ok<void>) _stored = changed;
    } finally {
      _waiting.remove(waiting);
      _show(_shown(_stored!));
    }
    return result;
  }

  T _shown(T stored) => _waiting
      .where((waiting) => waiting.showAtOnce)
      .fold(stored, (value, waiting) => waiting.change(value));
}

final class _Change<T> {
  const _Change(this.change, {required this.showAtOnce});

  final T Function(T value) change;
  final bool showAtOnce;
}
