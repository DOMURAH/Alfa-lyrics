import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_premium_app/domain/models/subject.dart';
import 'package:flutter_premium_app/presentation/pages/collections_page.dart';
import 'package:flutter_premium_app/presentation/providers/subjects_provider.dart';

void main() {
  testWidgets('can create a collection and add an existing subject',
      (tester) async {
    final subject = Subject(
      id: 1,
      title: 'Sujet existant',
      theme: 'Science',
      type: 'Note',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          subjectsProvider.overrideWith(
            (ref) => SubjectsNotifier(ref)..state = [subject],
          ),
        ],
        child: const MaterialApp(home: CollectionsPage()),
      ),
    );

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Ma collection');
    await tester.tap(find.text('Créer'));
    await tester.pumpAndSettle();

    expect(find.text('Ma collection'), findsOneWidget);

    await tester.tap(find.text('Ma collection'));
    await tester.pumpAndSettle();

    expect(find.text('Sujet existant'), findsOneWidget);

    await tester.tap(find.text('Sujet existant'));
    await tester.tap(find.text('Ajouter'));
    await tester.pumpAndSettle();

    expect(find.text('1 sujet(s)'), findsOneWidget);
  });
}
