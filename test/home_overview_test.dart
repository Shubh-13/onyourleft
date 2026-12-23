import 'package:data/data.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('home overview shows Distance, Duration, Sessions, Calories, Steps',
      (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );

    await tester.pumpWidget(await buildTestApp(database: db));
    await tester.pumpAndSettle();

    expect(find.text('Distance'), findsWidgets);
    expect(find.text('Duration'), findsWidgets);
    expect(find.text('Sessions'), findsWidgets);
    expect(find.text('Calories'), findsWidgets);
    expect(find.text('Steps'), findsWidgets);
    expect(find.text('Average pace'), findsNothing);
    expect(find.text('Elevation'), findsNothing);
  });
}
