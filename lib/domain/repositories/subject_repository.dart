import '../models/chapter.dart';
import '../models/subject.dart';

abstract class SubjectRepository {
  Future<List<Subject>> fetchSubjects();
  Future<Subject> createSubject(Subject subject);
  Future<void> updateSubject(Subject subject);
  Future<void> deleteSubject(int id);
  Future<List<Chapter>> fetchChapters(int subjectId);
  Future<Chapter> createChapter(Chapter chapter);
  Future<void> updateChapter(Chapter chapter);
  Future<void> deleteChapter(int id);
}
