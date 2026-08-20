import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/presentation/providers/repository_provider.dart';
import 'package:flutter_premium_app/presentation/providers/activity_provider.dart';

class SubjectsNotifier extends StateNotifier<List<Subject>> {
  SubjectsNotifier(this.ref) : super([]) {
    _load();
  }

  final Ref ref;

  Future<void> _load() async {
    final repo = ref.read(subjectRepositoryProvider);
    try {
      final list = await repo.fetchSubjects();
      state = list;
    } catch (_) {
      state = [];
    }
  }

  Future<void> createSubject(Subject subject) async {
    final repo = ref.read(subjectRepositoryProvider);
    final created = await repo.createSubject(subject);
    state = [created, ...state];
    
    ref.read(activityProvider.notifier).logActivity(
      'Sujet créé',
      'Le sujet "${subject.title}" a été créé.',
    );
  }

  Future<void> updateSubject(Subject subject) async {
    final repo = ref.read(subjectRepositoryProvider);
    await repo.updateSubject(subject);
    state = [
      for (final s in state)
        if (s.id == subject.id) subject else s
    ];
    
    ref.read(activityProvider.notifier).logActivity(
      'Sujet modifié',
      'Le sujet "${subject.title}" a été mis à jour.',
    );
  }

  Future<void> refresh() async => _load();
}

final subjectsProvider = StateNotifierProvider<SubjectsNotifier, List<Subject>>(
  (ref) => SubjectsNotifier(ref),
);
