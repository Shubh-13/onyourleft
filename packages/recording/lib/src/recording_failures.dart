/// Typed recording failures mapped from native `PlatformException` codes.
sealed class RecordingException implements Exception {
  const RecordingException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class RecordingPermissionException extends RecordingException {
  const RecordingPermissionException([
    super.message = 'Fine location permission is required to record.',
  ]);
}

final class RecordingCoarseOnlyException extends RecordingException {
  const RecordingCoarseOnlyException([
    super.message = 'Approximate location cannot be used for recording.',
  ]);
}

final class RecordingNotVisibleException extends RecordingException {
  const RecordingNotVisibleException([
    super.message = 'Recording must start from a visible screen.',
  ]);
}

final class RecordingStateException extends RecordingException {
  const RecordingStateException(super.message);
}

final class RecordingSchemaException extends RecordingException {
  const RecordingSchemaException([
    super.message = 'activity.db schema version is not 1.',
  ]);
}

final class RecordingStorageException extends RecordingException {
  const RecordingStorageException(super.message);
}

final class RecordingUnavailableException extends RecordingException {
  const RecordingUnavailableException([
    super.message = 'Recording is only available on Android.',
  ]);
}

/// Maps a platform error code to a typed [RecordingException].
RecordingException recordingExceptionFromCode(String code, String? message) {
  final text = (message == null || message.isEmpty) ? code : message;
  return switch (code) {
    'permission_denied' => RecordingPermissionException(text),
    'coarse_only' => RecordingCoarseOnlyException(text),
    'not_visible' => RecordingNotVisibleException(text),
    'invalid_state' ||
    'session_active' ||
    'invalid_type' =>
      RecordingStateException(text),
    'schema_mismatch' => RecordingSchemaException(text),
    'storage' => RecordingStorageException(text),
    'unavailable' => RecordingUnavailableException(text),
    _ => RecordingStorageException(text),
  };
}
