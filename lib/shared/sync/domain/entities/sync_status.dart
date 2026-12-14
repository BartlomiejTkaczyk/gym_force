import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/core/errors/app_error.dart';

part 'sync_status.freezed.dart';

/// How the exchange of data with the account is going.
@freezed
abstract class SyncStatus with _$SyncStatus {
  const factory SyncStatus({
    /// Whether an exchange is running now.
    @Default(false) bool running,

    /// When the last exchange ended well; null before the first one.
    DateTime? syncedAt,

    /// Why the latest exchange failed; null when it went well.
    AppError? error,
  }) = _SyncStatus;
}
