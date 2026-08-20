import 'package:flutter_premium_app/domain/models/chapter.dart';

abstract class ChapterRepository {
  Future<List<Chapter>> fetchChapters(int subjectId);
  Future<List<Chapter>> fetchAllChapters();
  Future<Chapter> createChapter(Chapter chapter);
  Future<void> updateChapter(Chapter chapter);
  Future<void> deleteChapter(int id);
}
