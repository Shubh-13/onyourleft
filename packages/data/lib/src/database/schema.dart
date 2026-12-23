/// Drift owns schema migrations. The Android recording writer must match this
/// version (`PRAGMA user_version`) before writing samples.
const int activitySchemaVersion = 1;

/// App-private SQLite file name. On Android this is
/// `Context.getDatabasePath("activity.db")`.
const String activityDatabaseFileName = 'activity.db';

/// Milliseconds both Drift and the Android writer must set with
/// `PRAGMA busy_timeout`.
const int activityBusyTimeoutMs = 5000;

/// Writer contract for the later recording plugin.
///
/// During `RECORDING` or `PAUSED`, the Android foreground service is the only
/// sample writer. It opens the same app-private `activity.db` with the same
/// bundled SQLite library (not platform `android.database.sqlite`), WAL,
/// foreign keys, and [activityBusyTimeoutMs].
///
/// Dart repositories in this package are for review reads. They may insert the
/// initial activity row only if the recording plugin does not own that insert.
/// Sample, heart-rate, and pause inserts exist so tests and the debug seed
/// helper can populate rows; production recording must not write samples from
/// Dart while a session is active.
///
/// Table and column names are the design names (`startedAtEpochMs`,
/// `location_samples`, and so on). After stop or discard, the writer
/// checkpoints WAL. Schema changes land in Drift first; the Android writer is
/// updated in the same change.
const String activityWriterContract = '''
During RECORDING/PAUSED the Android service writes samples. Dart reads.
Dart may insert the initial activity row only if the plugin does not.
''';
