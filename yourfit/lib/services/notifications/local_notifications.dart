import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:permission_handler/permission_handler.dart';

/// Local notifications service for hydration reminders and other notifications
class LocalNotifications {
  LocalNotifications._();

  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // Notification channel IDs
  static const String hydrationChannelId = 'hydration_reminders';
  static const String workoutChannelId = 'workout_reminders';
  static const String generalChannelId = 'general_notifications';

  // Notification IDs
  static const int hydrationReminderId = 1000;
  static const int workoutReminderId = 2000;

  /// Initialize the notification service
  static Future<void> init() async {
    // Initialize timezones
    tz.initializeTimeZones();
    
    // Android settings
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    
    // iOS settings
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    
    // Initialize
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    
    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
    
    // Create notification channels for Android
    if (Platform.isAndroid) {
      await _createNotificationChannels();
    }
  }

  /// Create notification channels for Android
  static Future<void> _createNotificationChannels() async {
    const hydrationChannel = AndroidNotificationChannel(
      hydrationChannelId,
      'Hydration Reminders',
      description: 'Reminders to stay hydrated throughout the day',
      importance: Importance.high,
      enableVibration: true,
      playSound: true,
    );
    
    const workoutChannel = AndroidNotificationChannel(
      workoutChannelId,
      'Workout Reminders',
      description: 'Reminders for your scheduled workouts',
      importance: Importance.high,
      enableVibration: true,
      playSound: true,
    );
    
    const generalChannel = AndroidNotificationChannel(
      generalChannelId,
      'General Notifications',
      description: 'General app notifications and updates',
      importance: Importance.defaultImportance,
      enableVibration: true,
      playSound: true,
    );
    
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    
    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(hydrationChannel);
      await androidPlugin.createNotificationChannel(workoutChannel);
      await androidPlugin.createNotificationChannel(generalChannel);
    }
  }

  /// Handle notification tap
  static void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap based on payload
    if (kDebugMode) {
      print('Notification tapped: ${response.payload}');
    }
    // You can navigate to specific screens based on the payload
  }

  /// Request notification permissions
  static Future<bool> requestPermissions() async {
    if (Platform.isIOS) {
      final iosPlugin = _notifications
          .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      
      if (iosPlugin != null) {
        final granted = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        return granted ?? false;
      }
    } else if (Platform.isAndroid) {
      // Android 13+ requires notification permission
      if (await Permission.notification.isDenied) {
        final status = await Permission.notification.request();
        return status.isGranted;
      }
      return true;
    }
    return false;
  }

  /// Check if notifications are enabled
  static Future<bool> areNotificationsEnabled() async {
    if (Platform.isAndroid) {
      final androidPlugin = _notifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      return await androidPlugin?.areNotificationsEnabled() ?? false;
    } else if (Platform.isIOS) {
      // For iOS, check permission status
      return await Permission.notification.isGranted;
    }
    return false;
  }

  /// Schedule hydration reminders
  static Future<void> scheduleHydrationReminders({
    required int intervalHours,
    required int startHour,
    required int endHour,
  }) async {
    // Cancel existing hydration reminders
    await cancelHydrationReminders();
    
    // Calculate reminder times
    final now = tz.TZDateTime.now(tz.local);
    var nextReminder = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      startHour,
    );
    
    // If start time has passed today, start tomorrow
    if (nextReminder.isBefore(now)) {
      nextReminder = nextReminder.add(const Duration(days: 1));
    }
    
    // Schedule reminders for the next 7 days
    int notificationId = hydrationReminderId;
    for (int day = 0; day < 7; day++) {
      var reminderTime = nextReminder.add(Duration(days: day));
      
      while (reminderTime.hour < endHour) {
        await _notifications.zonedSchedule(
          notificationId++,
          '💧 Time to Hydrate!',
          'Remember to drink water and stay hydrated',
          reminderTime,
          NotificationDetails(
            android: AndroidNotificationDetails(
              hydrationChannelId,
              'Hydration Reminders',
              channelDescription: 'Reminders to stay hydrated throughout the day',
              importance: Importance.high,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
              largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
            ),
            iOS: const DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.time,
          payload: 'hydration_reminder',
        );
        
        reminderTime = reminderTime.add(Duration(hours: intervalHours));
      }
    }
  }

  /// Cancel all hydration reminders
  static Future<void> cancelHydrationReminders() async {
    // Cancel notifications with IDs from hydrationReminderId to hydrationReminderId + 100
    for (int id = hydrationReminderId; id < hydrationReminderId + 100; id++) {
      await _notifications.cancel(id);
    }
  }

  /// Show instant notification
  static Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
    String channelId = generalChannelId,
  }) async {
    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          'YourFit Notifications',
          channelDescription: 'Notifications from YourFit app',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: payload,
    );
  }

  /// Schedule a workout reminder
  static Future<void> scheduleWorkoutReminder({
    required DateTime dateTime,
    required String workoutName,
    int? id,
  }) async {
    final notificationId = id ?? (workoutReminderId + dateTime.millisecondsSinceEpoch ~/ 1000);
    
    await _notifications.zonedSchedule(
      notificationId,
      '💪 Workout Time!',
      'Time for your $workoutName workout',
      tz.TZDateTime.from(dateTime, tz.local),
      NotificationDetails(
        android: AndroidNotificationDetails(
          workoutChannelId,
          'Workout Reminders',
          channelDescription: 'Reminders for your scheduled workouts',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'workout_reminder:$workoutName',
    );
  }

  /// Cancel a specific notification
  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Cancel all notifications
  static Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }

  /// Get pending notifications
  static Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }
}