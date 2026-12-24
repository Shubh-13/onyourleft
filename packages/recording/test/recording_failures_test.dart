import 'package:flutter_test/flutter_test.dart';
import 'package:recording/recording.dart';

void main() {
  test('maps known native codes to typed failures', () {
    expect(
      recordingExceptionFromCode('permission_denied', null),
      isA<RecordingPermissionException>(),
    );
    expect(
      recordingExceptionFromCode('not_visible', 'no activity'),
      isA<RecordingNotVisibleException>(),
    );
    expect(
      recordingExceptionFromCode('session_active', 'busy'),
      isA<RecordingStateException>(),
    );
    expect(
      recordingExceptionFromCode('storage', 'disk'),
      isA<RecordingStorageException>(),
    );
  });
}
