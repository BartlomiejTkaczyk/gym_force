import 'package:gym_force/features/training/domain/ports/rest_reminder.dart';
import 'package:gym_force/features/training/infrastructure/adapters/local_notification_rest_reminder.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rest_reminder_provider.g.dart';

/// Notifies the user that a rest has ended while the app is away.
@Riverpod(keepAlive: true)
RestReminder restReminder(Ref ref) => LocalNotificationRestReminder();
