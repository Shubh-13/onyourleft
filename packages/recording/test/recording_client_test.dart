import 'package:domain/domain.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recording/recording.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const methods = MethodChannel(recordingMethodChannelName);
  late RecordingClient client;
  late List<MethodCall> calls;

  setUp(() {
    calls = <MethodCall>[];
    client = RecordingClient(methods: methods);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, (call) async {
      calls.add(call);
      switch (call.method) {
        case 'hasFineLocationPermission':
          return true;
        case 'start':
        case 'pause':
        case 'resume':
        case 'currentSnapshot':
          return _snapshotMap(
            status: call.method == 'pause' ? 'PAUSED' : 'RECORDING',
          );
        case 'stop':
          return 'activity-1';
        case 'discard':
          return null;
        case 'recover':
          return _snapshotMap(status: 'PAUSED');
        default:
          throw PlatformException(code: 'unknown', message: call.method);
      }
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, null);
  });

  test('start sends RUN or WALK and parses the snapshot', () async {
    final snapshot = await client.start(ActivityType.walk);
    expect(calls.single.method, 'start');
    expect(calls.single.arguments, <String, Object?>{'type': 'WALK'});
    expect(snapshot.status, RecordingStatus.recording);
    expect(snapshot.activityId, 'activity-1');
  });

  test('pause resume stop discard recover use the command channel', () async {
    await client.pause();
    await client.resume();
    final id = await client.stop();
    await client.discard();
    final recovered = await client.recover();

    expect(
      calls.map((call) => call.method),
      ['pause', 'resume', 'stop', 'discard', 'recover'],
    );
    expect(id, 'activity-1');
    expect(recovered?.status, RecordingStatus.paused);
  });

  test('maps native permission errors to typed failures', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, (call) async {
      throw PlatformException(
        code: 'coarse_only',
        message: 'Approximate location cannot record.',
      );
    });

    expect(
      () => client.start(ActivityType.run),
      throwsA(isA<RecordingCoarseOnlyException>()),
    );
  });

  test('maps schema mismatch and missing plugin', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, (call) async {
      throw PlatformException(code: 'schema_mismatch', message: 'user_version');
    });
    expect(
      () => client.recover(),
      throwsA(isA<RecordingSchemaException>()),
    );

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, null);
    expect(
      () => client.pause(),
      throwsA(isA<RecordingUnavailableException>()),
    );
  });

  test('recover returns null when native reports idle', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(methods, (call) async => null);
    expect(await client.recover(), isNull);
  });
}

Map<String, Object?> _snapshotMap({required String status}) {
  return <String, Object?>{
    'status': status,
    'movingDurationMs': 1000,
    'distanceMeters': 10.0,
    'gpsLocked': true,
    'activityId': 'activity-1',
    'type': 'WALK',
    'lastLatitude': 1.0,
    'lastLongitude': 2.0,
  };
}
