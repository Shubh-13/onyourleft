import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:onyourleft/recording/permission_gateway.dart';
import 'package:recording/recording.dart';

import 'support/fakes.dart';
import 'support/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('launch without a location grant keeps home usable and skips recover',
      (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );
    final recording = FakeRecordingGateway(
      snapshot: const RecordingSnapshot(
        status: RecordingStatus.paused,
        movingDurationMs: 1000,
        distanceMeters: 10,
        gpsLocked: true,
        activityId: 'live-1',
        type: ActivityType.run,
      ),
    );
    final permissions = FakePermissionGateway(
      location: LocationReadiness.needsPermission,
    );

    await tester.pumpWidget(
      await buildTestApp(
        database: db,
        recording: recording,
        permissions: permissions,
      ),
    );
    await tester.pumpAndSettle();

    expect(recording.recoverCalls, 0);
    expect(find.text('Ready to record?'), findsOneWidget);
    expect(find.text('Distance'), findsWidgets);
    expect(find.text('Duration'), findsWidgets);
    expect(find.text('Sessions'), findsWidgets);
    expect(find.text('Calories'), findsWidgets);
    expect(find.text('Steps'), findsWidgets);
    expect(find.text('Session recovered'), findsNothing);
  });

  testWidgets('granting location recovers an in-progress session', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    final recording = FakeRecordingGateway(
      snapshot: const RecordingSnapshot(
        status: RecordingStatus.paused,
        movingDurationMs: 1000,
        distanceMeters: 10,
        gpsLocked: true,
        activityId: 'live-1',
        type: ActivityType.run,
      ),
    );
    final permissions = FakePermissionGateway(
      location: LocationReadiness.needsPermission,
    );

    await tester.pumpWidget(
      await buildTestApp(
        database: db,
        recording: recording,
        permissions: permissions,
      ),
    );
    await tester.pumpAndSettle();
    expect(recording.recoverCalls, 0);

    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();

    expect(recording.recoverCalls, 1);
    expect(find.text('Session recovered'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
  });

  testWidgets('recover failure leaves the home overview usable', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    await DebugSeed(db).insertCompletedRun(
      startedAtEpochMs: DateTime.now().millisecondsSinceEpoch,
    );
    final recording = FakeRecordingGateway()
      ..recoverError = StateError('plugin recover failed');

    await tester.pumpWidget(
      await buildTestApp(database: db, recording: recording),
    );
    await tester.pumpAndSettle();

    expect(recording.recoverCalls, 1);
    expect(find.text('Ready to record?'), findsOneWidget);
    expect(find.text('Distance'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('recovered recording Close returns home and keeps recording',
      (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    final recording = FakeRecordingGateway(
      snapshot: const RecordingSnapshot(
        status: RecordingStatus.recording,
        movingDurationMs: 12000,
        distanceMeters: 40,
        gpsLocked: true,
        activityId: 'live-1',
        type: ActivityType.run,
      ),
    );

    await tester.pumpWidget(
      await buildTestApp(database: db, recording: recording),
    );
    await tester.pumpAndSettle();

    expect(find.text('Run in progress'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Ready to record?'), findsOneWidget);
    expect(find.text('Recording in progress'), findsOneWidget);
    expect(recording.snapshot.status, RecordingStatus.recording);
  });

  testWidgets('Close on /record with nothing to pop returns home', (tester) async {
    final db = ActivityDatabase.memory();
    addTearDown(db.close);
    final recording = FakeRecordingGateway(
      snapshot: const RecordingSnapshot(
        status: RecordingStatus.recording,
        movingDurationMs: 12000,
        distanceMeters: 40,
        gpsLocked: true,
        activityId: 'live-1',
        type: ActivityType.run,
      ),
    );

    await tester.pumpWidget(
      await buildTestApp(database: db, recording: recording),
    );
    await tester.pumpAndSettle();
    expect(find.text('Run in progress'), findsOneWidget);

    final liveContext = tester.element(find.text('Run in progress'));
    GoRouter.of(liveContext).go('/record');
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Ready to record?'), findsOneWidget);
    expect(find.text('Recording in progress'), findsOneWidget);
    expect(recording.snapshot.status, RecordingStatus.recording);
  });
}
