import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/presentation/providers/repository_provider.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';

class DashboardStats {
  final int totalSubjects;
  final int totalChapters;
  final int totalMinutesSpent;
  final double globalProgress;
  final int objectivesReached;
  final List<Subject> recentSubjects;
  final List<Subject> favoriteSubjects;
  final List<Chapter> allChapters;
  final Map<DateTime, int> activityMap;

  const DashboardStats({
    this.totalSubjects = 0,
    this.totalChapters = 0,
    this.totalMinutesSpent = 0,
    this.globalProgress = 0.0,
    this.objectivesReached = 0,
    this.recentSubjects = const [],
    this.favoriteSubjects = const [],
    this.allChapters = const [],
    this.activityMap = const {},
  });
}

class DashboardNotifier extends StateNotifier<DashboardStats> {
  DashboardNotifier(this.ref) : super(const DashboardStats()) {
    load();
  }

  final Ref ref;

  Future<void> load() async {
    // IMPORTANT: utiliser ref.read ici pour éviter les dépendances implicites
    // (le recalcul est déclenché via refresh() ou via actions utilisateur).
    final subjects = ref.read(subjectsProvider);
    final chapterRepo = ref.read(chapterRepositoryProvider);

    List<Chapter> allChapters;
    try {
      allChapters = await chapterRepo.fetchAllChapters();
    } catch (_) {
      allChapters = [];
    }

    final totalMinutes =
        allChapters.fold<int>(0, (sum, c) => sum + c.minutesSpent);

    final completedChapters =
        allChapters.where((c) => c.status == ChapterStatus.completed).length;
    final globalProgress =
        allChapters.isEmpty ? 0.0 : completedChapters / allChapters.length;

    // Count chapters that have non-empty objectives and are completed
    final objectivesReached = allChapters
        .where((c) =>
            c.status == ChapterStatus.completed &&
            c.objectives != null &&
            c.objectives!.isNotEmpty)
        .length;

    // Exclure les sujets archivés
    final activeSubjects =
        subjects.where((s) => s.status != SubjectStatus.archived).toList();

    // Recent subjects (last 5 modified)
    final sortedSubjects = List<Subject>.from(activeSubjects)
      ..sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));
    final recentSubjects = sortedSubjects.take(5).toList();

    // Favorite subjects
    final favoriteSubjects = activeSubjects.where((s) => s.isFavorite).toList();

    // Activity map: group chapters by creation date (day only)
    final Map<DateTime, int> activityMap = {};
    for (final chapter in allChapters) {
      final dayKey = DateTime(chapter.createdAt.year, chapter.createdAt.month,
          chapter.createdAt.day);
      activityMap[dayKey] = (activityMap[dayKey] ?? 0) + 1;
    }
    // Also add subjects
    for (final subject in activeSubjects) {
      final dayKey = DateTime(subject.createdAt.year, subject.createdAt.month,
          subject.createdAt.day);
      activityMap[dayKey] = (activityMap[dayKey] ?? 0) + 1;
    }

    state = DashboardStats(
      totalSubjects: activeSubjects.length,
      totalChapters: allChapters.length,
      totalMinutesSpent: totalMinutes,
      globalProgress: globalProgress,
      objectivesReached: objectivesReached,
      recentSubjects: recentSubjects,
      favoriteSubjects: favoriteSubjects,
      allChapters: allChapters,
      activityMap: activityMap,
    );
  }
}

/// Provider calculé : recalcul dynamique dès que les sujets changent.
/// Comme `fetchAllChapters()` lit Hive, on utilise `ref.watch(subjectsProvider)`
/// comme signal principal de refresh (créer/modifier/supprimer un chapitre rafraîchit
/// aussi les sujets via `SubjectsNotifier.refresh()` dans le repo).
final dashboardProvider =
    StateNotifierProvider<DashboardNotifier, DashboardStats>((ref) {
  return DashboardNotifier(ref);
});
