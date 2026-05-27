import 'package:flutter_test/flutter_test.dart';
import 'package:alfa_music/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AlfaMusicApp(isFirstTime: true));
    expect(find.byType(AlfaMusicApp), findsOneWidget);
  });
}
