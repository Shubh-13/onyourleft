# data

Drift / SQLite persistence for onyourleft. UI code reads through repositories in this package and never opens SQLite directly.

## Database

One app-private file, `activity.db`. On Android the path is equivalent to `Context.getDatabasePath("activity.db")`. Drift opens it with the bundled SQLite from `package:sqlite3` (3.x bundles SQLite; `sqlite3_flutter_libs` is obsolete). Platform `android.database.sqlite` is not used.

Every connection sets:

- `PRAGMA journal_mode = WAL`
- `PRAGMA foreign_keys = ON`
- `PRAGMA busy_timeout = 5000`

Schema version is owned by Drift (`activitySchemaVersion`).

## Writer contract

During `RECORDING` or `PAUSED`, the Android recording service is the only sample writer. It must open the same file, use the same bundled SQLite library, and use the same table and column names as this package.

Dart repositories are for review reads. They may insert the initial activity row only if the later recording plugin does not own that insert. Sample, heart-rate, and pause inserts exist so tests and [DebugSeed] can populate rows.

After stop or discard, the writer checkpoints WAL. Schema changes land in Drift first; the Android writer is updated in the same change and must refuse to run against a mismatched `user_version`.

## Preferences

`shared_preferences` stores units, split defaults, keep-screen-on, and accent hex. Changing a split preference never rewrites historical activities.

## Debug seed

`DebugSeed.insertCompletedRun` writes a completed run with samples, elevation, a pause, and optional heart rate. Keep it out of production UI.
