import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/presentation/providers/repository_provider.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';
import 'package:flutter_premium_app/presentation/providers/activity_provider.dart';

class ChaptersNotifier extends StateNotifier<List<Chapter>> {
  ChaptersNotifier(this.ref, this.subjectId) : super([]) {
    _load();
  }

  final Ref ref;
  final int subjectId;

  Future<void> _load() async {
    final repo = ref.read(chapterRepositoryProvider);
    try {
      final list = await repo.fetchChapters(subjectId);
      state = list;
    } catch (_) {
      state = [];
    }
  }

  Future<void> createChapter(Chapter chapter) async {
    final repo = ref.read(chapterRepositoryProvider);
    final created = await repo.createChapter(chapter);
    state = [...state, created];
    await ref.read(subjectsProvider.notifier).refresh();
    
    ref.read(activityProvider.notifier).logActivity(
      'Chapitre créé',
      'Le chapitre "${chapter.title}" a été créé.',
    );
  }

  Future<void> updateChapter(Chapter chapter) async {
    final repo = ref.read(chapterRepositoryProvider);
    await repo.updateChapter(chapter);
    state = state.map((c) => c.id == chapter.id ? chapter : c).toList();
    
    ref.read(activityProvider.notifier).logActivity(
      'Chapitre modifié',
      'Le chapitre "${chapter.title}" a été mis à jour.',
    );
  }

  Future<void> deleteChapter(int id) async {
    final deletedChapter = state.firstWhere((c) => c.id == id);
    final repo = ref.read(chapterRepositoryProvider);
    await repo.deleteChapter(id);
    state = state.where((c) => c.id != id).toList();
    await ref.read(subjectsProvider.notifier).refresh();
    
    ref.read(activityProvider.notifier).logActivity(
      'Chapitre supprimé',
      'Le chapitre "${deletedChapter.title}" a été supprimé.',
    );
  }

  Future<void> reorderChapters(List<Chapter> updatedList) async {
    final repo = ref.read(chapterRepositoryProvider);
    
    // Mettre à jour l'état local immédiatement pour une interface fluide
    final newState = <Chapter>[];
    for (int i = 0; i < updatedList.length; i++) {
      newState.add(updatedList[i].copyWith(order: i));
    }
    state = newState;

    // Sauvegarder les modifications en base de données
    for (int i = 0; i < updatedList.length; i++) {
      final c = updatedList[i];
      if (c.order != i) {
        await repo.updateChapter(
          c.copyWith(order: i, modifiedAt: DateTime.now()),
        );
      }
    }
  }
}

StateNotifierProviderFamily<ChaptersNotifier, List<Chapter>, int>
    chaptersProvider = StateNotifierProvider.family(
  (ref, subjectId) => ChaptersNotifier(ref, subjectId),
);
