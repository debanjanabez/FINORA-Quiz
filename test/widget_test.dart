
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('FINORA home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const FinoraApp());

    expect(find.text('FINORA'), findsOneWidget);
    expect(find.text('Hey there! 👋'), findsOneWidget);
    expect(find.text('Choose your topic'), findsOneWidget);
    expect(find.text('Start Quiz →'), findsOneWidget);
  });
}
