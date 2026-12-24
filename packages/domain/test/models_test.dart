import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  test('activity type and status round-trip storage values', () {
    expect(ActivityType.run.storageValue, 'RUN');
    expect(ActivityType.walk.storageValue, 'WALK');
    expect(ActivityType.fromStorage('RUN'), ActivityType.run);
    expect(ActivityStatus.recording.storageValue, 'RECORDING');
    expect(ActivityStatus.fromStorage('PAUSED'), ActivityStatus.paused);
    expect(ActivityStatus.completed.isActive, isFalse);
    expect(ActivityStatus.paused.isActive, isTrue);
  });
}
