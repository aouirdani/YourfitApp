import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationsService {
	LocalNotificationsService._();
	static final LocalNotificationsService instance = LocalNotificationsService._();

	final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

	Future<void> initialize() async {
		tz.initializeTimeZones();

		const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
		final DarwinInitializationSettings iosInit = DarwinInitializationSettings(
			onDidReceiveLocalNotification: (id, title, body, payload) async {},
		);
		final InitializationSettings settings = InitializationSettings(android: androidInit, iOS: iosInit);
		await _plugin.initialize(settings);

		const AndroidNotificationChannel channel = AndroidNotificationChannel(
			'yourfit_hydration', 'Hydration Reminders',
			description: 'Reminders to log your water intake',
			importance: Importance.defaultImportance,
		);
		await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
	}

	Future<void> scheduleHydrationReminder({required int id, required Duration interval, String? body}) async {
		await _plugin.zonedSchedule(
			id,
			'Hydration reminder',
			body ?? 'Time to drink water and log your intake',
			tz.TZDateTime.now(tz.local).add(interval),
			const NotificationDetails(
				android: AndroidNotificationDetails('yourfit_hydration', 'Hydration Reminders'),
				iOS: DarwinNotificationDetails(),
			),
			androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
			uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
			matchDateTimeComponents: DateTimeComponents.time,
		);
	}

	Future<void> cancel(int id) => _plugin.cancel(id);
	Future<void> cancelAll() => _plugin.cancelAll();
}