import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (_isInitialized) return;

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings();

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    await _notificationsPlugin.initialize(initSettings);
    _isInitialized = true;
  }

  static Future<void> scheduleBreakReminder({
    required int hourInterval,
  }) async {
    await initialize();

    final prefs = await SharedPreferences.getInstance();
    final isEnabled = prefs.getBool('break_reminders_enabled') ?? true;

    if (!isEnabled) return;

    // Schedule recurring notification every hourInterval hours
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'break_reminder_channel',
      'Break Reminders',
      channelDescription: 'Reminders to take a fidget break',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      enableVibration: true,
      enableSound: true,
    );

    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    // Calculate next scheduled time
    final now = tz.TZDateTime.now(tz.local);
    final scheduledTime = now.add(Duration(hours: hourInterval));

    try {
      await _notificationsPlugin.zonedSchedule(
        0,
        'Time for a Fidget Break! 🎮',
        'Take a few minutes to relax with TapZen',
        scheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAndAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      print('Error scheduling notification: $e');
    }
  }

  static Future<void> cancelAllNotifications() async {
    await initialize();
    await _notificationsPlugin.cancelAll();
  }

  static Future<void> showInstantNotification({
    required String title,
    required String body,
  }) async {
    await initialize();

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'instant_notification_channel',
      'Instant Notifications',
      channelDescription: 'Instant app notifications',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );

    try {
      await _notificationsPlugin.show(
        1,
        title,
        body,
        notificationDetails,
      );
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  static Future<bool> isBreakRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('break_reminders_enabled') ?? true;
  }

  static Future<void> setBreakRemindersEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('break_reminders_enabled', enabled);

    if (enabled) {
      await scheduleBreakReminder(hourInterval: 1);
    } else {
      await cancelAllNotifications();
    }
  }
}
