import '../models/activity.dart';

abstract class ActivityRepository {
  Future<List<Activity>> fetchActivities();
  Future<Activity> createActivity(Activity activity);
}
