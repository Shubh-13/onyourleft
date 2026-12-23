# recording

Android-only Flutter plugin for GPS run and walk recording.

Dart sends `start`, `pause`, `resume`, `stop`, `discard`, and `recover` on a
`MethodChannel`. Live UI listens to a fixed-size snapshot `EventChannel`. The
full track is never sent on that channel. If the event sink is missing, native
code drops snapshots.

## SQLite

The foreground service writes the same app-private file Drift opens:

`context.getDatabasePath("activity.db")`

It loads the bundled SQLite that `package:sqlite3` 3.x ships through Dart native
assets, not platform `android.database.sqlite`.

On Android that library is packaged in the APK as `lib/<abi>/libsqlite3.so`.
The plugin:

1. `System.loadLibrary("sqlite3")`, with a fallback scan of
   `applicationInfo.nativeLibraryDir` for `libsqlite3.so`
2. Loads `liboyl_sqlite.so`, a small JNI bridge that `dlopen`s `libsqlite3.so`
   and binds only the symbols that library exports
3. Opens the database with `SQLITE_OPEN_READWRITE` (Drift owns schema create)
4. Sets `PRAGMA journal_mode=WAL`, `foreign_keys=ON`, `busy_timeout=5000`,
   `synchronous=NORMAL`
5. Refuses to record unless `PRAGMA user_version` is `1`

WAL checkpoint after stop or discard uses `PRAGMA wal_checkpoint(...)` because
the bundled library does not export `sqlite3_wal_checkpoint*`.

During `RECORDING` or `PAUSED` this service is the only sample writer.
