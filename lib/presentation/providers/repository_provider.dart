import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/data/repositories/subject_repository_impl.dart';
import 'package:flutter_premium_app/domain/repositories/subject_repository.dart';
import 'package:flutter_premium_app/data/repositories/chapter_repository_impl.dart';
import 'package:flutter_premium_app/domain/repositories/chapter_repository.dart';
import 'package:flutter_premium_app/data/repositories/activity_repository_impl.dart';
import 'package:flutter_premium_app/domain/repositories/activity_repository.dart';

final subjectRepositoryProvider = Provider<SubjectRepository>((ref) {
  return SubjectRepositoryImpl();
});

final chapterRepositoryProvider = Provider<ChapterRepository>((ref) {
  return ChapterRepositoryImpl();
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  return ActivityRepositoryImpl();
});
