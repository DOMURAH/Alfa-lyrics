import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_premium_app/domain/models/activity.dart';
import 'package:flutter_premium_app/domain/repositories/activity_repository.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  static const String _activityBoxName = 'activities';

  Future<Box<Map>> _openMapBox(String name) async {
    return await Hive.openBox<Map>(name);
  }

  @override
  Future<List<Activity>> fetchActivities() async {
    final box = await _openMapBox(_activityBoxName);
    final activities = box.toMap().entries.map((entry) {
      final map = Map<String, dynamic>.from(Map<dynamic, dynamic>.from(entry.value));
      map['id'] = map['id'] ?? entry.key;
      return Activity.fromJson(map);
    }).toList();

    activities.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return activities;
  }

  @override
  Future<Activity> createActivity(Activity activity) async {
    final box = await _openMapBox(_activityBoxName);
    final id = await box.add(activity.toJson());
    final created = activity.copyWith(id: id);
    await box.put(id, created.toJson());
    return created;
  }
}
