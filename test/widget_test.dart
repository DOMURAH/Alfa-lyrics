import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_premium_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PremiumApp());
    expect(find.byType(PremiumApp), findsOneWidget);
  });
}
