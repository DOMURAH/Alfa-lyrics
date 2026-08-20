import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/domain/repositories/subject_repository.dart';

class SubjectRepositoryImpl implements SubjectRepository {
  static const String _subjectBoxName = 'subjects';
  static const String _chapterBoxName = 'chapters';

  Future<Box<Map>> _openMapBox(String name) async {
    return await Hive.openBox<Map>(name);
  }

  @override
  Future<List<Subject>> fetchSubjects() async {
    final box = await _openMapBox(_subjectBoxName);
    final chapterBox = await _openMapBox(_chapterBoxName);

    // Count chapters per subject dynamically
    final chapterCounts = <int, int>{};
    for (final map in chapterBox.values) {
      if (map['subjectId'] != null) {
        final subjectId = map['subjectId'] as int;
        chapterCounts[subjectId] = (chapterCounts[subjectId] ?? 0) + 1;
      }
    }

    final subjects = box.toMap().entries.map((entry) {
      final map =
          Map<String, dynamic>.from(Map<dynamic, dynamic>.from(entry.value));
      final id = map['id'] ?? entry.key;
      final normalized = Map<String, dynamic>.from(map)..['id'] = id;

      final subject = Subject.fromJson(normalized);
      // Inject the dynamically calculated count
      return subject.copyWith(chapterCount: chapterCounts[id] ?? 0);
    }).toList();

    subjects.sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));
    return subjects;
  }

  @override
  Future<Subject> createSubject(Subject subject) async {
    final box = await _openMapBox(_subjectBoxName);
    final id = await box.add(subject.toJson());
    final created = subject.copyWith(id: id);
    await box.put(id, created.toJson());
    return created;
  }

  @override
  Future<void> updateSubject(Subject subject) async {
    final box = await _openMapBox(_subjectBoxName);
    if (subject.id == null) return;
    await box.put(subject.id, subject.toJson());
  }

  @override
  Future<void> deleteSubject(int id) async {
    final box = await _openMapBox(_subjectBoxName);
    await box.delete(id);

    final chapterBox = await _openMapBox(_chapterBoxName);
    final chapterKeys = chapterBox.keys.where((key) {
      final map = chapterBox.get(key);
      return map != null && map['subjectId'] == id;
    }).toList();
    await chapterBox.deleteAll(chapterKeys);
  }

  @override
  Future<List<Chapter>> fetchChapters(int subjectId) async {
    final box = await _openMapBox(_chapterBoxName);
    return box
        .toMap()
        .entries
        .map((entry) {
          final map = Map<String, dynamic>.from(
              Map<dynamic, dynamic>.from(entry.value));
          map['id'] = map['id'] ?? entry.key;
          return Chapter.fromJson(map);
        })
        .where((chapter) => chapter.subjectId == subjectId)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  @override
  Future<Chapter> createChapter(Chapter chapter) async {
    final chapterBox = await _openMapBox(_chapterBoxName);
    final subjectBox = await _openMapBox(_subjectBoxName);
    final id = await chapterBox.add(chapter.toJson());
    final created = chapter.copyWith(id: id);
    await chapterBox.put(id, created.toJson());

    final subjectKey = created.subjectId;
    final subjectMap = subjectBox.get(subjectKey);
    if (subjectMap != null) {
      final subject = Subject.fromJson(Map<String, dynamic>.from(subjectMap));
      await subjectBox.put(
        subjectKey,
        subject.copyWith(chapterCount: subject.chapterCount + 1).toJson(),
      );
    }

    return created;
  }

  @override
  Future<void> updateChapter(Chapter chapter) async {
    final box = await _openMapBox(_chapterBoxName);
    if (chapter.id == null) return;
    await box.put(chapter.id, chapter.toJson());
  }

  @override
  Future<void> deleteChapter(int id) async {
    final box = await _openMapBox(_chapterBoxName);
    await box.delete(id);
  }
}
