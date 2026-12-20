import 'package:gym_force/core/result/result.dart';

/// A notification from the system at the end of a rest, for when the app
/// is not on the screen. There is one at a time: a new one takes the place
/// of the last.
abstract interface class RestReminder {
  /// Names these notifications where the system lists them, e.g. in its
  /// notification settings: [name], with [description] under it. Given
  /// again when the app's language changes.
  Future<Result<void>> changeName({
    required String name,
    required String description,
  });

  /// Asks the user to allow notifications; the system asks only the first
  /// time.
  Future<Result<void>> requestPermission();

  /// Shows [title] and [body] at [at], unless cancelled before.
  Future<Result<void>> schedule({
    required DateTime at,
    required String title,
    required String body,
  });

  /// Takes the notification back: before it is shown, or from the list
  /// once it is.
  Future<Result<void>> cancel();
}
