import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    tz.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);

    final androidImpl = _plugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.requestNotificationsPermission();

    _initialized = true;
  }

  Future<void> scheduleEventReminder({
    required String eventId,
    required String title,
    required DateTime eventStart,
  }) async {
    await init();

    final reminderTime = eventStart.subtract(const Duration(minutes: 2));
    final now = DateTime.now();
    if (!reminderTime.isAfter(now)) return;

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'groupapp_reminders',
        'Promemoria eventi',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );

    final scheduledDate = tz.TZDateTime.from(reminderTime, tz.local);
    debugPrint('Scheduling reminder for $title at $scheduledDate (now: $now)');

    try {
      await _plugin.zonedSchedule(
        eventId.hashCode,
        'GroupApp',
        title,
        scheduledDate,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      debugPrint('zonedSchedule error: $e');
    }
  }

  Future<void> cancelEventReminder(String eventId) async {
    await init();
    await _plugin.cancel(eventId.hashCode);
  }
}
