import 'package:gym_force/core/result/result.dart';

/// Tells the user in the app that a rest has ended: a short sound and a
/// vibration.
abstract interface class RestChime {
  Future<Result<void>> play();
}
