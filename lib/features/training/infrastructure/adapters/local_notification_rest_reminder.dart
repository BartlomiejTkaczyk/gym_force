import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/domain/ports/rest_reminder.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:timezone/timezone.dart' as tz;

/// Schedules the notification with the system on Android and iOS. On other
/// platforms, e.g. in the browser preview, it does nothing.
final class LocalNotificationRestReminder implements RestReminder {
  LocalNotificationRestReminder() : _plugin = FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  Future<void>? _initialized;
  Future<void>? _permission;

  static const _id = 1;

  /// The Android channel of the notification.
  static const _channelId = 'rest_end';

  /// The channel's name and description, as given to [changeName].
  String? _name;
  String? _description;

  NotificationDetails get _details => NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      // changeName comes first and makes the channel, so this name is used
      // only if that failed; the id stands in if it never came.
      _name ?? _channelId,
      channelDescription: _description,
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
    ),
    // iOS gives the notification a sound only with presentSound. Shown in
    // the app, where it is never meant to come, it would be heard only.
    // The sound is the app's bell, built into the Runner target.
    iOS: DarwinNotificationDetails(
      presentAlert: false,
      presentBanner: false,
      presentList: false,
      presentBadge: false,
      presentSound: true,
      sound: 'rest_end.wav',
    ),
  );

  static bool get _isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  Future<Result<void>> changeName({
    required String name,
    required String description,
  }) => _run('Naming the rest notifications', () async {
    _name = name;
    _description = description;
    await _initialize();
    // Makes the channel, or renames it when it is there. iOS has no
    // channels.
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          AndroidNotificationChannel(
            _channelId,
            name,
            description: description,
            importance: Importance.high,
          ),
        );
  });

  @override
  Future<Result<void>> requestPermission() => _run(
    'Asking to allow notifications',
    () => _permission ??= _askPermission(),
  );

  @override
  Future<Result<void>> schedule({
    required DateTime at,
    required String title,
    required String body,
  }) => _run('Scheduling the rest notification', () async {
    await _initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    // Android 14 and later lets an app ring on time only if the user allows
    // it in the settings; otherwise the system may ring it later.
    final onTime = await android?.canScheduleExactNotifications() ?? true;
    await _plugin.zonedSchedule(
      id: _id,
      title: title,
      body: body,
      // A moment in time: its zone does not matter.
      scheduledDate: tz.TZDateTime.from(at, tz.UTC),
      notificationDetails: _details,
      androidScheduleMode: onTime
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  });

  @override
  Future<Result<void>> cancel() =>
      _run('Cancelling the rest notification', () async {
        await _initialize();
        await _plugin.cancel(id: _id);
      });

  Future<void> _initialize() => _initialized ??= _plugin.initialize(
    settings: const InitializationSettings(
      // The status bar shows only the icon's outline, and the launcher icon
      // is a solid square, so notifications use a barbell silhouette.
      android: AndroidInitializationSettings('@drawable/ic_notification'),
      // Asked when the first rest starts, not when the app does.
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );

  Future<void> _askPermission() async {
    await _initialize();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  Future<Result<void>> _run(
    String operation,
    Future<void> Function() action,
  ) async {
    if (!_isSupported) return const Ok(null);
    try {
      await action();
      return const Ok(null);
    } on Object catch (error, stackTrace) {
      appLog.error(
        '$operation failed: ${error.runtimeType} → UnexpectedError',
        null,
        stackTrace,
      );
      return Err(UnexpectedError(cause: error, stackTrace: stackTrace));
    }
  }
}
