import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_premium_app/domain/models/chapter.dart';
import 'package:flutter_premium_app/domain/repositories/chapter_repository.dart';

class ChapterRepositoryImpl implements ChapterRepository {
  static const String _chapterBoxName = 'chapters';

  Future<Box<Map>> _openMapBox(String name) async {
    return await Hive.openBox<Map>(name);
  }

  @override
  Future<List<Chapter>> fetchChapters(int subjectId) async {
    final box = await _openMapBox(_chapterBoxName);
    return box.toMap().entries
        .map((entry) {
          final map = Map<String, dynamic>.from(Map<dynamic, dynamic>.from(entry.value));
          map['id'] = map['id'] ?? entry.key;
          return Chapter.fromJson(map);
        })
        .where((c) => c.subjectId == subjectId)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  @override
  Future<List<Chapter>> fetchAllChapters() async {
    final box = await _openMapBox(_chapterBoxName);
    return box.toMap().entries
        .map((entry) {
          final map = Map<String, dynamic>.from(Map<dynamic, dynamic>.from(entry.value));
          map['id'] = map['id'] ?? entry.key;
          return Chapter.fromJson(map);
        })
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<Chapter> createChapter(Chapter chapter) async {
    final box = await _openMapBox(_chapterBoxName);
    final id = await box.add(chapter.toJson());
    final created = chapter.copyWith(id: id);
    await box.put(id, created.toJson());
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
