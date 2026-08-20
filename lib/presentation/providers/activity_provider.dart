import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/activity.dart';
import 'package:flutter_premium_app/presentation/providers/repository_provider.dart';

class ActivityNotifier extends StateNotifier<List<Activity>> {
  ActivityNotifier(this.ref) : super([]) {
    _load();
  }

  final Ref ref;

  Future<void> _load() async {
    final repo = ref.read(activityRepositoryProvider);
    try {
      final list = await repo.fetchActivities();
      state = list;
    } catch (_) {
      state = [];
    }
  }

  Future<void> logActivity(String title, String description) async {
    final repo = ref.read(activityRepositoryProvider);
    final activity = Activity(title: title, description: description);
    final created = await repo.createActivity(activity);
    
    // Insérer en haut de la liste
    state = [created, ...state];
  }
}

final activityProvider = StateNotifierProvider<ActivityNotifier, List<Activity>>((ref) {
  return ActivityNotifier(ref);
});
