import 'package:data/data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onyourleft/ui/detail/detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:onyourleft/bootstrap/app_bootstrap.dart';
import 'package:onyourleft/recording/wakelock_gateway.dart';
import 'package:onyourleft/state/providers.dart';
import 'package:onyourleft/ui/theme/app_theme.dart';
import 'package:onyourleft/ui/theme/accent.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('activity detail shows a graph when samples exist', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    final seeded = await DebugSeed(db).insertCompletedRun();

    final services = AppServices(
      database: db,
      preferences: await ActivityPreferences.open(),
      recording: FakeRecordingGateway(),
      permissions: FakePermissionGateway(),
      wakelock: NoopWakelockGateway(),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appServicesProvider.overrideWithValue(services),
        ],
        child: MaterialApp(
          theme: buildDarkAccentTheme(defaultAccent),
          home: DetailScreen(activityId: seeded.id),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LineChart), findsWidgets);
    expect(find.byKey(const Key('graph-pace')), findsOneWidget);
    expect(find.text('Pace'), findsWidgets);
    expect(find.text('Distance'), findsWidgets);
    expect(find.byTooltip('Edit'), findsOneWidget);
    expect(find.byTooltip('Delete'), findsOneWidget);
  });
}
