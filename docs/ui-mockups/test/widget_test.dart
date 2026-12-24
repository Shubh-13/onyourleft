import 'package:flutter_test/flutter_test.dart';

import 'package:ui_mockups/main.dart';

void main() {
  testWidgets('Home screen shows start actions', (WidgetTester tester) async {
    await tester.pumpWidget(const MockupApp());
    expect(find.text('Start run'), findsOneWidget);
    expect(find.text('Start walk'), findsOneWidget);
  });
}
