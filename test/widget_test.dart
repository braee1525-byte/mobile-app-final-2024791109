import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Recipe Explorer app test', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.text('Recipe Explorer'), findsOneWidget);
    expect(find.text('Welcome to Recipe Explorer!'), findsOneWidget);
  });
}
