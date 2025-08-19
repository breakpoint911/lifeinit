import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _notificationService =
      NotificationService._internal();

  factory NotificationService() {
    return _notificationService;
  }

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings(
          '@mipmap/ic_launcher',
        ); // Uses your app icon

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestSoundPermission: false,
          requestBadgePermission: false,
          requestAlertPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    tz.initializeTimeZones();

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> requestPermissions() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'lifeinit_channel_id',
          'LIFEINIT Reminders',
          channelDescription: 'Channel for document expiry reminders',
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // New generic function to schedule multiple reminders for any item
  Future<void> scheduleExpiryReminders({
    required String itemId,
    required String itemName,
    required String itemType,
    required DateTime expiryDate,
  }) async {
    final now = DateTime.now();
    final baseNotificationId = itemId.hashCode.abs();
    final reminderIntervals = [30, 15, 7, 3, 1];

    for (int i = 0; i < reminderIntervals.length; i++) {
      final days = reminderIntervals[i];
      final scheduledDate = expiryDate.subtract(Duration(days: days));

      if (scheduledDate.isAfter(now)) {
        await scheduleNotification(
          id: baseNotificationId + i, // Create a unique ID for each reminder
          title: '$itemType Expiring Soon!',
          body:
              'Your "$itemName" is expiring in $days days on ${DateFormat.yMMMd().format(expiryDate)}.',
          scheduledDate: scheduledDate,
        );
      }
    }
  }

  // New generic function to cancel all reminders for an item
  Future<void> cancelAllScheduledRemindersForItem(String itemId) async {
    final baseNotificationId = itemId.hashCode.abs();
    final reminderIntervals = [30, 15, 7, 3, 1];
    for (int i = 0; i < reminderIntervals.length; i++) {
      await flutterLocalNotificationsPlugin.cancel(baseNotificationId + i);
    }
  }
}
