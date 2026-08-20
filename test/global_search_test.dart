import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_premium_app/core/utils/global_search.dart';

void main() {
  group('GlobalSearchMatcher', () {
    test(
        'matches subject title, description, tags, theme, type and chapter content',
        () {
      final matches = GlobalSearchMatcher.matchesQuery(
        query: 'meditation',
        title: 'Routine de méditation',
        description: 'Un parcours de calme et de présence.',
        theme: 'Spiritualité',
        type: 'Cours',
        tags: ['mindfulness', 'bien-être'],
        content: 'Pratique guidée du souffle',
      );

      expect(matches, isTrue);
    });

    test('matches date values and chapter titles', () {
      final matches = GlobalSearchMatcher.matchesQuery(
        query: '2026-07-01',
        title: 'Plan d’apprentissage',
        createdAt: DateTime(2026, 7, 1),
        content: 'Exercices de concentration',
      );

      expect(matches, isTrue);
    });
  });
}
