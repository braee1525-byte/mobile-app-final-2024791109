import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('FlavorHub app test', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());
    await tester.pump();

    expect(find.text('FlavorHub'), findsOneWidget);
  });
}