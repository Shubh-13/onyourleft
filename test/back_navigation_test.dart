import 'package:data/data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:onyourleft/ui/home/activity_tile.dart';

import 'support/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpSeededApp(WidgetTester tester, ActivityDatabase db) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(await buildTestApp(database: db));
    await tester.pumpAndSettle();
  }

  Future<void> openFirstActivity(WidgetTester tester) async {
    final tile = find.byType(ActivityTile).hitTestable().first;
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    await tester.pumpAndSettle();
  }

  testWidgets('saved activity opened from home can go back with the app bar', (
    tester,
  ) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );

    await pumpSeededApp(tester, db);
    expect(find.text('Ready to record?'), findsOneWidget);

    await openFirstActivity(tester);
    expect(find.byTooltip('Back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Recent activity'), findsOneWidget);
    expect(find.byType(ActivityTile), findsWidgets);
  });

  testWidgets('saved activity opened from home can go back with system back', (
    tester,
  ) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );

    await pumpSeededApp(tester, db);
    await openFirstActivity(tester);
    expect(find.byTooltip('Back'), findsOneWidget);

    final popped = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(popped, isTrue);
    expect(find.text('Recent activity'), findsOneWidget);
    expect(find.byType(ActivityTile), findsWidgets);
  });

  testWidgets('saved activity opened from history returns to history', (
    tester,
  ) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );

    await pumpSeededApp(tester, db);
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('History'), findsWidgets);

    await openFirstActivity(tester);
    expect(find.byTooltip('Back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('History'), findsWidgets);
    expect(find.text('Recent activity'), findsNothing);
  });

  testWidgets(
    'saved activity opened from history can go back with system back',
    (tester) async {
      final db = ActivityDatabase.memory();
      addTearDown(db.close);
      await DebugSeed(db).insertCompletedRun(
        startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
      );

      await pumpSeededApp(tester, db);
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();

      await openFirstActivity(tester);
      expect(find.byTooltip('Back'), findsOneWidget);

      final popped = await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(popped, isTrue);
      expect(find.text('History'), findsWidgets);
      expect(find.text('Recent activity'), findsNothing);
    },
  );

  testWidgets('splits returns to the saved activity', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );

    await pumpSeededApp(tester, db);
    await openFirstActivity(tester);
    await tester.scrollUntilVisible(
      find.text('View splits'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('View splits'));
    await tester.pumpAndSettle();

    expect(find.text('Splits'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('View splits'), findsOneWidget);
    expect(find.byTooltip('Edit'), findsOneWidget);
  });

  testWidgets('system back from history returns to home', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);

    await pumpSeededApp(tester, db);
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('History'), findsWidgets);

    final popped = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(popped, isTrue);
    expect(find.text('Ready to record?'), findsOneWidget);
  });

  testWidgets('system back from settings returns to home', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);

    await pumpSeededApp(tester, db);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsWidgets);

    final popped = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(popped, isTrue);
    expect(find.text('Ready to record?'), findsOneWidget);
  });
}
