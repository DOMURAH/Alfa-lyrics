import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_premium_app/data/services/notification_service.dart';

void main() {
  setUp(() {
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Paris'));
  });

  test('schedules the next day when the chosen time is already passed', () {
    final now = tz.TZDateTime(tz.local, 2026, 7, 1, 7, 30);

    final scheduled = NotificationService.instance.computeNextScheduledDate(
      const TimeOfDay(hour: 7, minute: 0),
      now: now,
    );

    expect(scheduled.year, 2026);
    expect(scheduled.month, 7);
    expect(scheduled.day, 2);
    expect(scheduled.hour, 7);
    expect(scheduled.minute, 0);
  });
}
