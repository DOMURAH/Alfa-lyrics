import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const int _dailyReminderId = 1;
  static const String _tag = 'NotificationService';

  Future<void> initialize() async {
    developer.log('Initialization started...', name: _tag);
    tzdata.initializeTimeZones();

    // On prépare une liste de fuseaux compatibles dans l'ordre de préférence
    List<String> preferredZones = [
      'Africa/Antananarivo',
      'Indian/Antananarivo',
      'Etc/GMT-3'
    ];
    String chosenZone = 'Etc/GMT-3'; // Repli universel absolu (+03:00)

    try {
      final String detectedZone = await FlutterTimezone.getLocalTimezone();
      developer.log('FlutterTimezone.getLocalTimezone() => $detectedZone',
          name: _tag);

      if (detectedZone.isNotEmpty && detectedZone != 'Europe/Paris') {
        // Si le fuseau détecté est valide et n'est pas Europe/Paris, on le place en priorité
        preferredZones.insert(0, detectedZone);
      }
    } catch (e) {
      developer.log('Failed to get local timezone from system. Error: $e',
          name: _tag);
    }

    // On boucle sur nos options jusqu'à ce que le package 'timezone' en accepte une
    for (String zone in preferredZones) {
      try {
        final location = tz.getLocation(zone);
        tz.setLocalLocation(location);
        chosenZone = zone;
        developer.log('Successfully set local location to: $chosenZone',
            name: _tag);
        break; // On a trouvé un fuseau valide, on arrête la recherche
      } catch (_) {
        developer.log('Zone "$zone" not found in database, trying next...',
            name: _tag);
      }
    }

    // Si aucun des fuseaux nommés n'a fonctionné, on applique le GMT-3 fixe
    if (tz.local.name == 'UTC' && chosenZone == 'Etc/GMT-3') {
      try {
        tz.setLocalLocation(tz.getLocation('Etc/GMT-3'));
        developer.log('Forced absolute backup timezone: Etc/GMT-3', name: _tag);
      } catch (e) {
        developer.log(
            'Critical: Could not even set Etc/GMT-3. Using default database local.',
            name: _tag);
      }
    }

    // --- Le reste de votre code d'initialisation reste inchangé ---
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        developer.log('Notification clicked: ${response.payload}', name: _tag);
      },
    );

    developer.log('Creating Android notification channel...', name: _tag);
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            'daily_learning_reminder',
            'Rappels d’apprentissage',
            description: 'Notifications quotidiennes pour votre apprentissage',
            importance: Importance.max,
            enableVibration: true,
            playSound: true,
          ),
        );
    developer.log(
        'Initialization complete. Current effective timezone: ${tz.local.name}',
        name: _tag);
  }

  Future<void> _configureLocalTimeZone() async {
    try {
      final String timeZoneName = await FlutterTimezone.getLocalTimezone();
      developer.log(
        'FlutterTimezone.getLocalTimezone() => $timeZoneName',
        name: _tag,
      );

      // Mapping connu: certains OS / libs retournent un nom différent de tzdata.
      // Objectif: utiliser la timezone locale device sans provoquer de schedule incorrect.
      final Map<String, String> tzMapping = {
        'Indian/Antananarivo': 'Africa/Antananarivo',
      };

      final String resolvedName = tzMapping[timeZoneName] ?? timeZoneName;

      try {
        tz.setLocalLocation(tz.getLocation(resolvedName));
        developer.log(
          'tz.local set to: ${tz.local.name}',
          name: _tag,
        );
      } on tz.LocationNotFoundException {
        // Dernier recours: UTC pour éviter de retomber implicitement sur Europe/Paris.
        developer.log(
          'tzdata does not know "$resolvedName". Falling back to UTC.',
          name: _tag,
        );
        tz.setLocalLocation(tz.getLocation('UTC'));
        developer.log('tz.local set to: ${tz.local.name}', name: _tag);
      }
    } catch (e) {
      // Si on ne peut pas résoudre: fallback UTC (pas Europe/Paris).
      developer.log(
        'Failed to resolve local timezone. Falling back to UTC. Error: $e',
        name: _tag,
        error: e,
      );
      tz.setLocalLocation(tz.getLocation('UTC'));
    }
  }

  Future<bool> requestPermissions() async {
    developer.log('Requesting permissions...', name: _tag);

    final androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final bool? notificationsGranted =
        await androidImplementation?.requestNotificationsPermission();

    developer.log(
      'POST_NOTIFICATIONS granted: $notificationsGranted',
      name: _tag,
    );

    final bool? exactAlarmsGranted =
        await androidImplementation?.requestExactAlarmsPermission();

    developer.log('SCHEDULE_EXACT_ALARM granted: $exactAlarmsGranted',
        name: _tag);

    final bool? iosGranted = await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    developer.log('iOS permissions granted: $iosGranted', name: _tag);

    // Exemption des optimisations de batterie (Vital pour Oppo/Xiaomi/Vivo)
    try {
      if (await Permission.ignoreBatteryOptimizations.isDenied) {
        developer.log(
          'Requesting Ignore Battery Optimizations permission...',
          name: _tag,
        );
        await Permission.ignoreBatteryOptimizations.request();
      }
    } catch (e) {
      developer.log(
        'Skip battery optimization exemption (permission handler plugin missing/unavailable). Error: $e',
        name: _tag,
        error: e,
      );
    }

    return notificationsGranted ?? true;
  }

  tz.TZDateTime computeNextScheduledDate(
    TimeOfDay time, {
    tz.TZDateTime? now,
  }) {
    final current = now ?? tz.TZDateTime.now(tz.local);

    var scheduledDate = tz.TZDateTime(
      tz.local,
      current.year,
      current.month,
      current.day,
      time.hour,
      time.minute,
    );

    // Ensure the scheduled date is strictly in the future
    if (!scheduledDate.isAfter(current)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    developer.log('Current tz.local time: $current', name: _tag);
    developer.log(
        'Calculated next scheduled date: $scheduledDate (tz=${tz.local.name})',
        name: _tag);

    return scheduledDate;
  }

  Future<void> syncDailyReminder({
    required bool remindersEnabled,
    required bool dailyEnabled,
    required TimeOfDay time,
    required String title,
    required String body,
  }) async {
    if (remindersEnabled && dailyEnabled) {
      await scheduleDailyReminder(time: time, title: title, body: body);
      return;
    }

    await cancelDailyReminder();
  }

  Future<void> scheduleDailyReminder({
    required TimeOfDay time,
    required String title,
    required String body,
  }) async {
    developer.log(
      'Scheduling daily reminder for ${time.hour}:${time.minute}...',
      name: _tag,
    );

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'daily_learning_reminder',
      'Rappels d’apprentissage',
      channelDescription: 'Notifications quotidiennes pour votre apprentissage',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      ticker: 'Rappel d’apprentissage',
      category: AndroidNotificationCategory.alarm,
      visibility: NotificationVisibility.public,
    );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    final scheduledDate = computeNextScheduledDate(time);

    // Try exact scheduling first, fallback to inexact if permission is stealth-denied by OS
    try {
      await _notificationsPlugin.zonedSchedule(
        id: _dailyReminderId,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: platformChannelSpecifics,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: 'daily_reminder',
      );
    } catch (e) {
      developer.log('Exact schedule failed, falling back to inexact. Error: $e',
          name: _tag, error: e);

      await _notificationsPlugin.zonedSchedule(
        id: _dailyReminderId,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: platformChannelSpecifics,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: 'daily_reminder',
      );
    }

    await _checkPendingNotifications();
  }

  Future<void> cancelDailyReminder() async {
    developer.log('Canceling daily reminder (ID: $_dailyReminderId)...',
        name: _tag);
    await _notificationsPlugin.cancel(id: _dailyReminderId);
    developer.log('Daily reminder canceled.', name: _tag);
    await _checkPendingNotifications();
  }

  Future<void> showTestNotification() async {
    developer.log('Sending instant test notification...', name: _tag);

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'daily_learning_reminder',
      'Rappels d’apprentissage',
      channelDescription: 'Notifications quotidiennes pour votre apprentissage',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    await _notificationsPlugin.show(
      id: _dailyReminderId + 10,
      title: 'Test de notification',
      body: 'Cette notification a bien été envoyée par l’application.',
      notificationDetails: platformChannelSpecifics,
      payload: 'test_notification',
    );

    developer.log('Instant test notification sent.', name: _tag);
  }

  Future<void> _checkPendingNotifications() async {
    final pendingNotificationRequests =
        await _notificationsPlugin.pendingNotificationRequests();

    developer.log(
      '--- Active Pending Notifications: ${pendingNotificationRequests.length} ---',
      name: _tag,
    );

    for (final request in pendingNotificationRequests) {
      developer.log(
        'ID: ${request.id}, Title: ${request.title}, Body: ${request.body}, Payload: ${request.payload}',
        name: _tag,
      );
    }
  }
}
