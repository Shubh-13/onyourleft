# V1 Technical Design

Technical design for the first version of this open-source, local-first Android activity tracking app. It implements [V1 requirements](v1-requirements.md). Recording, storage, review, and metrics run on the phone. There is no backend, account, or sync.

Status: **design draft for implementation.** Product scope remains defined by the requirements document. Section 9 records the independent review. The five requested review items are now applied in sections 1–8 and marked resolved in section 9.

Framework: **Flutter**, Android-only for V1. iOS is deferred. Dart owns UI and orchestration. The Android foreground location service and GPS sampling live behind a Flutter plugin.

---

## 1. Goals and constraints

- GPS run and walk recording with an Android location foreground service
- All activity data stored on device in SQLite via Drift
- Track database excluded from Android backup and device transfer
- Calendar, activity detail, maps, graphs, and a fully configurable post-activity split view
- Splits are derived after recording from raw samples; the app does not hardcode split intervals
- Open-source map tiles; no proprietary maps SDK
- Heart rate and elevation shown only when data exists
- Flutter / Dart UI, Material 3, single Flutter activity host
- Android `minSdk` 26; fine location at runtime; notifications on API 33+
- iOS is out of scope for V1; plugin APIs stay Android-backed and must not assume a second platform yet

Canonical stored units are SI: meters, milliseconds, degrees, beats per minute. The UI converts for display.

---

## 2. Architecture

Four conceptual modules, expressed as Dart packages plus one Android plugin implementation. Feature screens stay as libraries inside the app package.

```
app          Flutter UI, navigation, Riverpod, MapLibre, charts
recording    Dart plugin API + Android foreground service, GPS client, recording state machine
data         Drift / SQLite, shared preferences, repositories
domain       Pure Dart models, GPS filter, distance, summaries, split engine
```

`domain` is a pure Dart package with no Flutter or Android types. `data` and `recording` depend on `domain`. `app` depends on all three. UI never talks to SQLite or `LocationManager` directly.

`app` libraries: `ui/home`, `ui/recording`, `ui/detail`, `ui/calendar`, `ui/splits`, `ui/settings`, `ui/map`, `ui/theme`.

Stack choices:

| Concern | Choice |
| --- | --- |
| UI | Flutter, Material 3, light and dark |
| Navigation | `go_router` |
| State | Riverpod |
| Domain | Pure Dart |
| Persistence | Drift on one app-private SQLite file (`activity.db`), WAL enabled, shared SQLite library |
| Preferences | `shared_preferences` |
| Recording bridge | Flutter plugin: `MethodChannel` for commands, `EventChannel` for live snapshots |
| Android recording | Kotlin foreground service, `LocationManager` |
| Maps | `maplibre_gl` with OpenStreetMap-based tiles |
| Charts | `fl_chart` |

The recording plugin is the only component allowed to write samples during a session. Dart orchestrates start, pause, resume, and stop. Live UI listens to the plugin event stream. Review screens read Drift.

### Why the write path stays on Android

A Flutter isolate can be paused or killed while the screen is off. GPS callbacks and per-sample commits therefore run in the Android foreground service, not in Dart. The service writes the same SQLite file that Drift opens for reads. WAL mode allows the service writer and the Flutter reader to coexist.

Both sides open one app-private file at `context.getDatabasePath("activity.db")` with `MODE_PRIVATE`. Both use the same SQLite library: the bundled SQLite shipped with Drift (`sqlite3_flutter_libs`), not platform `android.database.sqlite`. The database is never placed on external storage.

The GPS filter and distance math are specified in `domain` and reimplemented in Kotlin inside the plugin so recording does not depend on a live Dart isolate. Dart uses the same `domain` rules when recomputing summaries and splits from stored samples.

### Data flow

```mermaid
flowchart LR
  GPS[GPS_PROVIDER 1 Hz] --> Filter[Android GPS filter]
  Filter --> Engine[Foreground service]
  Engine --> DB[(SQLite samples + activity)]
  Engine --> Snap[EventChannel snapshot]
  Snap --> Live[Live Flutter UI + notification]
  DB --> Drift[Drift repositories]
  Drift --> Review[Detail / calendar]
  Drift --> Splits[Dart split engine]
  Splits --> SplitUI[Configurable split view]
  Prefs[(shared_preferences)] --> UI[UI display]
```

1. GPS fix → native filter → accepted sample with timestamp, moving time, and cumulative distance
2. Service commits each accepted sample immediately. The activity header is updated on a slower cadence, not on every fix
3. Service emits a compact snapshot on the `EventChannel`; live UI draws the route and current metrics from that snapshot
4. Stop recomputes summary fields from samples and Dart navigates to activity detail
5. Detail, calendar, and splits read Drift. Maps and charts load only the sample columns they need. The split view recomputes from a slim ordered projection for the interval the user just chose

Plugin commands on the `MethodChannel`: `start(type)`, `pause()`, `resume()`, `stop()`, `discard()`, `recover()`. Snapshot events include status, moving duration, distance, last coordinate, GPS lock state, and the latest accepted sample.

---

## 3. Data model

One SQLite database, `activity.db`, WAL enabled, stored at the app-private path `context.getDatabasePath("activity.db")`. Drift and the recording service open that same file with the same bundled SQLite library. At most one activity may be `RECORDING` or `PAUSED`. Child rows use `ON DELETE CASCADE`.

Backup is disabled for this database. The app sets `android:allowBackup="false"` and excludes `activity.db`, `activity.db-wal`, and `activity.db-shm` from cloud backup and device-to-device transfer in both legacy backup XML and Android 12+ `dataExtractionRules`. V1 has no export path.

```
activities 1 ─── * location_samples
activities 1 ─── * heart_rate_samples
activities 1 ─── * pause_intervals
```

Splits, graph series, map polylines, calendar buckets, and pace are derived at read time. Split rows are not stored.

Drift table definitions in `data` are the Dart source of truth for the schema. The Android writer uses the same table and column names.

### `activities`

Inserted when recording starts so an in-progress session can be recovered.

| Field | Type | Notes |
| --- | --- | --- |
| `id` | `TEXT` PK | UUID |
| `type` | `TEXT` | `RUN` or `WALK` |
| `status` | `TEXT` | `RECORDING`, `PAUSED`, `COMPLETED` |
| `startedAtEpochMs` | `INTEGER` | Wall clock |
| `endedAtEpochMs` | `INTEGER` NULL | Null while in progress |
| `startedTimeZoneId` | `TEXT` | Calendar day grouping |
| `elapsedDurationMs` | `INTEGER` | Wall time, including pauses |
| `movingDurationMs` | `INTEGER` | Time excluding pauses; used for pace |
| `pausedDurationMs` | `INTEGER` | Sum of pause intervals |
| `distanceMeters` | `REAL` | Cache; recomputed from samples at stop |
| `avgPaceSecPerKm` | `REAL` NULL | Cache |
| `elevationGainMeters` | `REAL` NULL | Null if no altitude samples |
| `elevationLossMeters` | `REAL` NULL | |
| `avgHeartRateBpm` | `INTEGER` NULL | Null if no heart-rate rows |
| `maxHeartRateBpm` | `INTEGER` NULL | |
| `hasElevationData` | `INTEGER` | |
| `hasHeartRateData` | `INTEGER` | |
| `sampleCount` | `INTEGER` | |
| `lastSampleSequence` | `INTEGER` | `-1` if none |
| `currentSegmentIndex` | `INTEGER` | Increments on resume |
| `updatedAtEpochMs` | `INTEGER` | Last durable write |
| `title` | `TEXT` NULL | User title, editable after save |
| `notes` | `TEXT` NULL | User description, editable after save |
| `mapSnapshotPath` | `TEXT` NULL | App-private PNG of the route on map tiles |

Indexes: `startedAtEpochMs`, `status`. Summary columns are caches for calendar and headers. Detail and splits treat samples as the source of truth.

### `location_samples`

One row per accepted GPS fix. Rejected fixes are not stored.

| Field | Type | Notes |
| --- | --- | --- |
| `id` | `INTEGER` PK | Autoincrement |
| `activityId` | `TEXT` FK | |
| `sequence` | `INTEGER` | From `0`, unique with `activityId` |
| `segmentIndex` | `INTEGER` | Pause breaks |
| `timestampEpochMs` | `INTEGER` | Per-sample wall clock |
| `elapsedRealtimeNanos` | `INTEGER` | Monotonic order |
| `movingElapsedMs` | `INTEGER` | Cumulative moving time |
| `latitude` | `REAL` | |
| `longitude` | `REAL` | |
| `altitudeMeters` | `REAL` NULL | Elevation when available |
| `horizontalAccuracyMeters` | `REAL` NULL | |
| `verticalAccuracyMeters` | `REAL` NULL | |
| `speedMps` | `REAL` NULL | Provider speed; pace is derived |
| `bearingDeg` | `REAL` NULL | |
| `distanceDeltaMeters` | `REAL` | Geodesic delta from previous sample in the same segment |
| `cumulativeDistanceMeters` | `REAL` | Distance from session start |

Indexes: unique (`activityId`, `sequence`); (`activityId`, `timestampEpochMs`).

Distance rules:

- Distance is the geodesic delta between consecutive accepted samples in the same segment
- The first sample of a segment has `distanceDeltaMeters = 0`; the jump across a pause is excluded
- While paused, GPS samples are not written
- `cumulativeDistanceMeters` is monotonic non-decreasing
- Near-stationary fixes are still stored, with `distanceDeltaMeters = 0`, so time-interval splits remain valid

`timestampEpochMs` and `cumulativeDistanceMeters` together are what make arbitrary post-hoc splits possible.

### `heart_rate_samples`

Optional stream, stored separately because cadence may differ from GPS.

| Field | Type |
| --- | --- |
| `id` | `INTEGER` PK |
| `activityId` | `TEXT` FK |
| `timestampEpochMs` | `INTEGER` |
| `bpm` | `INTEGER` |

V1 has no heart-rate pairing UI and no third-party sensor integration. The table and graphs exist so a series can be shown if rows are present; otherwise review omits heart rate.

### `pause_intervals`

| Field | Type | Notes |
| --- | --- | --- |
| `id` | `INTEGER` PK | |
| `activityId` | `TEXT` FK | |
| `pausedAtEpochMs` | `INTEGER` | |
| `resumedAtEpochMs` | `INTEGER` NULL | Null while currently paused |

On pause: insert an open interval, set `PAUSED`. On resume: close the interval, increment `currentSegmentIndex`, set `RECORDING`.

### Preferences (`shared_preferences`)

| Key | Notes |
| --- | --- |
| `unitSystem` | `METRIC` or `IMPERIAL` |
| `splitKind` | `DISTANCE` or `TIME`; last choice for opening the split view |
| `splitDistanceMeters` | Any positive distance; default `1000` is only a starting value |
| `splitDurationMs` | Any positive duration; default `60000` is only a starting value |
| `keepScreenOnDuringRecording` | Recording preference |

Changing a split preference never rewrites historical activities. Splits are always recomputed from samples.

---

## 4. Recording, location, and storage

### Foreground service

The Android plugin hosts `RecordingService`, a started location foreground service (`foregroundServiceType="location"`). The service is declared `android:exported="false"`. Dart starts it from a visible screen after granting fine location (and notification permission on API 33+). `ACCESS_BACKGROUND_LOCATION` is not required.

The service is the only writer during a session. Flutter UI does not own recording state. Leaving the Flutter UI or turning the screen off does not stop recording.

Notification: ongoing, low importance. Shows type, moving duration, distance, and Pause/Resume plus Stop. Notification actions call the service directly so they work even if the Dart isolate is not running. Those actions use explicit intents and immutable `PendingIntent`s (`FLAG_IMMUTABLE`). The notification may invoke only `PAUSE`, `RESUME`, and `STOP`. `STOP` and `discard` no-op unless the caller is this app or the ongoing notification.

State machine:

```
Idle → Recording ⇄ Paused → Finalizing → Idle
              ↑
         Recovered (paused)
```

- **Start.** Dart requests permissions, then `start(type)`. The service inserts the activity as `RECORDING`, calls `startForeground` immediately, and requests GPS updates
- **Pause.** Stop location updates, freeze moving time, write the pause interval
- **Resume.** Restart GPS; do not add distance across the pause gap
- **Stop.** Allowed from recording or paused. Recompute summaries from samples, mark `COMPLETED`, stop the service. Dart then opens activity detail

Displayed duration is moving time. Elapsed wall time is stored as well.

### Location provider

Use Android `LocationManager` with `GPS_PROVIDER` only. Do not use network or fused providers in V1: assisted fixes can jump the track and corrupt pace and distance. Do not use a Flutter geolocation plugin as the recording source.

- Updates: 1000 ms, minDistance 0, dedicated `HandlerThread`
- Ignore fixes until the first sample with accuracy ≤ 20 m
- After lock, reject accuracy > 25 m
- Reject implied speed above 12 m/s for run or 6 m/s for walk
- Drop mock locations and stale timestamps
- Store raw GPS altitude when present; the elevation graph and gain/loss smooth GPS noise, then apply a 3 m threshold

### Callbacks into storage

```
LocationManager (GPS, 1 Hz)
  → HandlerThread: filter, distance, accumulate
  → single DB writer: SQLite insert of the accepted sample
  → EventChannel snapshot → Flutter live UI and map
```

Each accepted sample is committed immediately. No delayed batch. At 1 Hz this limits crash loss to the in-flight fix. The activity header is not rewritten on every fix. Header fields (`distanceMeters`, durations, `sampleCount`, `lastSampleSequence`, `updatedAtEpochMs`, and related caches) are updated every 5 seconds and always on pause, resume, stop, and recover. Filtering and distance math never run on the Android main thread or the Flutter UI isolate.

The live map may keep an in-memory polyline of snapshots received while the UI is visible. SQLite remains authoritative. When the UI returns from background, it reloads only the map columns it needs from Drift: `segmentIndex`, `latitude`, and `longitude`.

### Crash recovery

On Flutter launch, Drift queries for `RECORDING` or `PAUSED`. Dart then calls `recover()` on the plugin if needed.

- Restore the in-progress row, samples, and pause intervals
- If the process died while `RECORDING`, treat the gap as a pause and restore as `PAUSED`
- After reboot, do not auto-start GPS; restore as `PAUSED`
- The user resumes or finishes. Stop always finalizes from persisted samples

`START_STICKY` is acceptable only because SQLite, not process memory, is authoritative. On sticky restart, the service reattaches only if a `RECORDING` or `PAUSED` row exists; otherwise it stops immediately. If the OS blocks a background service restart, a notification opens the app to the recovered session.

Schema migrations are owned by Drift. The Android writer must be updated in the same change as any Drift migration that touches recording tables.

---

## 5. Split computation

Splits are a pure Dart `domain` function over stored samples. Interval length is chosen after recording.

```
computeSplits(
  samples,                                      // ordered; timestamp, movingElapsedMs, cumulativeDistanceMeters
  interval: Distance(meters) | Time(movingMs),
  direction: TimePerDistance | DistancePerTime
): List<Split>
```

Each split carries index, start/end moving time, start/end cumulative distance, duration, distance, and pace. The last split may be partial and is included. Empty or single-point tracks yield an empty list.

**Time-per-distance.** Walk `cumulativeDistanceMeters`. When distance crosses `k * D`, linearly interpolate `movingElapsedMs`. Report duration and pace for that distance bucket.

**Distance-per-time.** Walk `movingElapsedMs`. When moving time crosses `k * T`, linearly interpolate `cumulativeDistanceMeters`. Report distance covered in that time bucket.

Interpolation uses the two samples that bracket the crossing. Pause gaps are already excluded from moving time and cumulative distance. The function is unit-agnostic; the UI converts SI results.

The same function serves the post-session screen and historical review. Detail graphs use the raw sample series. Split boundaries are independent of any drawing smoothing.

Maps and charts do not load every sample column. Map queries select `segmentIndex`, `latitude`, and `longitude`. Split queries select `sequence`, `movingElapsedMs`, `cumulativeDistanceMeters`, and `timestampEpochMs`. Pace, elevation, and heart-rate graphs select only the columns each series needs. For a long activity, Drift loads that slim ordered projection once; the split view recomputes in memory when the user changes the interval.

---

## 6. UI

**Home.** Start a run or start a walk. GPS readiness, permission prompts, recent activities. If a session was recovered, a banner to resume or finish. Calendar and settings are one tap away.

**Live recording.** Full-screen map, follow camera, metric strip (duration, distance, current pace, GPS status), pause/resume/stop. Optional keep-screen-on. Same screen for run and walk.

**Save activity.** After stop, the user can set a title and description. The app stores a snapshot of the route on map tiles with that activity.

**Activity detail.** Shown after save and later from calendar or recents. Saved map snapshot of the route on tiles, summary metrics, graphs of pace, distance, and elevation or heart rate when those series exist. Missing series omit that graph only. Title and description can be edited. The activity can be deleted. A control opens the split view. Map and chart loads use column projections rather than full sample rows.

**Calendar.** Month grid. Dates with completed activities are marked. Selecting a date lists that day’s runs and walks.

**Split view.** User picks any positive distance interval or any positive time interval, and either time-per-distance or distance-per-time. Results are a table plus a chart. Changing the interval recomputes immediately from stored samples.

**Settings.** Units, default split interval and direction, keep screen on while recording. No account, sync, or sharing.

Theme follows the system, with light and dark appearances.

---

## 7. Maps

`maplibre_gl` with OpenStreetMap-based vector tiles and a disk tile cache. Show OSM attribution. Draw the route from local samples during recording and on activity detail.

Do not use a proprietary maps SDK. Do not use `tile.openstreetmap.org` as the app tile backend.

Recording, history, metrics, and splits work with no network. If tiles cannot load, still draw the track on a blank map. Offline basemap download is out of scope for V1.

---

## 8. Out of scope for this design

No iOS client in V1, no cycling or other sports, no social or messaging surfaces, no accounts or sync, no third-party import/export, no hardcoded split distances, no heart-rate pairing flow. Schema and graphs already tolerate missing elevation and heart rate.

---

## 9. Review: security and efficiency

Status: **addressed / resolved** for the five items applied in this revision:

1. Disable backup of the track database — applied in sections 1 and 3 (S1)
2. Pin one private SQLite file and library — applied in sections 2 and 3 (S2)
3. Lock down the service and notification intents — applied in section 4 (S3)
4. Do not rewrite the activity header every second — applied in sections 2 and 4 (E1)
5. Do not load every sample column for maps and charts — applied in sections 2, 5, and 6 (E2)

The original review text below is retained for the record. Other findings in this section were not applied.

Independent review of the Flutter V1 design.

### Verdicts

**Security.** The local-only, no-account model removes remote attack surface, and keeping GPS writes inside a location foreground service is the right durability choice. The design still leaves the highest-value asset—precise tracks, including likely home and routine locations—underspecified at rest and in transit: backup and extraction rules, app-private database path, lock-screen notification contents, tile-request leakage, and native command/service exposure are not pinned down. Dual access to one SQLite file from Drift’s bundled SQLite and Android’s platform SQLite is also an integrity risk, which is a security property for a recording app.

**Efficiency.** Calendar and header reads can stay cheap because `activities` already caches summaries, and post-hoc splits are correctly modeled as an in-memory scan of ordered samples. The expensive parts are under-specified: 1 Hz immediate commits plus a header update on every accepted fix, loading every sample column for detail/map/graphs/splits, EventChannel and polyline growth if snapshots are allowed to carry the full track, and WAL checkpoint behavior with two SQLite stacks on one file. Typical 30–90 minute sessions are feasible; multi-hour tracks and repeated split recomputation will feel the missing projection, downsampling, and write-batching rules.

### Findings

#### S1 — High — security — Precise tracks can leave the device through backup and extraction

**What the design currently says.** All activity data lives in `activity.db` on the phone. There is no backend, account, or sync. Backup, `android:allowBackup`, `fullBackupContent`, and `dataExtractionRules` are not specified.

**Why it matters.** A GPS history is a location dossier. Default Android backup and device-to-device transfer can copy the database, WAL, and SHM files off the phone even when the app itself never uploads. That contradicts the local-residency requirement in practice.

**Recommendation.** Set `android:allowBackup="false"` and exclude `activity.db`, `activity.db-wal`, and `activity.db-shm` from cloud backup and device transfer in both legacy backup XML and Android 12+ data-extraction rules. Document that V1 has no export path.

#### S2 — High — security — Database path, file mode, and SQLite stack are unspecified

**What the design currently says.** One file, `activity.db`, is opened by Drift in Dart and by Android SQLite in the recording service. WAL is enabled. The directory, `Context` API, and which `libsqlite` each side loads are not specified.

**Why it matters.** Drift on Flutter commonly uses a bundled SQLite (`sqlite3_flutter_libs`), while `android.database.sqlite` uses the platform library. Two SQLite builds locking and checkpointing the same WAL file is unsupported and can corrupt or truncate tracks. If the file is created under a world-accessible or poorly chosen path, other apps or backup agents can read coordinates. A mismatched path also splits “the” database into two files, so recovery and review disagree.

**Recommendation.** Pin one absolute app-private path (for example `context.getDatabasePath("activity.db")` or the equivalent no-backup files dir) and require both Drift and the service to open that exact file. Use one SQLite implementation for both connections, or confine writes to a single owner and have the other side read through that owner. Open with `MODE_PRIVATE`, never external storage. Enable foreign keys on every connection.

#### S3 — High — security — Foreground service and notification intents are not locked down

**What the design currently says.** `RecordingService` is a started location foreground service. Notification Pause/Resume/Stop call the service directly so they work when the Dart isolate is dead. `START_STICKY` is allowed. Export flags, intent actions, and `PendingIntent` mutability are not specified.

**Why it matters.** An exported service or a mutable/implicit pending intent lets another app start, pause, stop, or discard a session, or inject a fake recover. Sticky restart plus an implicit start intent widens that window after process death. Discard is destructive.

**Recommendation.** Declare the service `android:exported="false"`. Use explicit intents and immutable pending intents (`FLAG_IMMUTABLE`). Accept only a fixed action set (`PAUSE`, `RESUME`, `STOP`) from the notification. Require `STOP`/`discard` to no-op unless the caller is the app or the ongoing notification. On sticky restart, reattach only if a `RECORDING`/`PAUSED` row exists; otherwise stop immediately.

#### S4 — Medium — security — Runtime permission set is incomplete for the stated service model

**What the design currently says.** Fine location at runtime; notifications on API 33+; `ACCESS_BACKGROUND_LOCATION` is not required; `foregroundServiceType="location"`. Dart starts the service from a visible screen.

**Why it matters.** A location FGS on current Android also needs `FOREGROUND_SERVICE` and, from API 34, `FOREGROUND_SERVICE_LOCATION`. Starting location updates from the background without a visible activity is restricted even with a FGS. If pause tears the service down, resume from the notification or after process death can fail or push the product toward background location. Coarse-only grants must be rejected; approximate fixes would be stored as if they were GPS.

**Recommendation.** Declare `ACCESS_FINE_LOCATION`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_LOCATION`, and `POST_NOTIFICATIONS` (API 33+). Keep `ACCESS_BACKGROUND_LOCATION` undeclared. Start the FGS only from a visible activity after a fine-location grant. Keep the FGS and notification alive across pause so resume does not need a background start. Treat a coarse-only grant as “cannot record.”

#### S5 — Medium — security — Ongoing notification can leak live location context on the lock screen

**What the design currently says.** The notification is ongoing and low importance, and shows type, moving duration, distance, and Pause/Resume plus Stop.

**Why it matters.** Distance and activity type on a locked screen disclose that the user is out running or walking and how far they have gone. Combined with a later unlocked detail map, that is sensitive even without a backend.

**Recommendation.** Set notification visibility to `VISIBILITY_PRIVATE` (or secret) and put a generic public version on the lock screen. Keep precise metrics on the unlocked notification and in-app UI.

#### S6 — Medium — security — Map tile fetches reveal track location to the tile host

**What the design currently says.** `maplibre_gl` loads OpenStreetMap-based vector tiles with a disk cache. The live map follows the user; detail draws the saved trace. Recording and review work offline; tiles are optional for drawing the track.

**Why it matters.** Tile x/y/z requests are a location side channel. Following the camera at 1 Hz, or opening a historical activity, tells the tile operator where the user is or was, including home if the track starts or ends there. Disk cache reduces repeat fetches and also leaves a location-correlated cache on device.

**Recommendation.** Use HTTPS only. Do not attach coordinates, activity ids, or a unique install id to tile requests. Prefer a viewport that updates on a coarse threshold rather than every GPS fix. Store the tile cache in app-private storage and exclude it from backup with the database. Keep the existing offline fallback so a tile outage never blocks recording.

#### S7 — Medium — security — MethodChannel commands and `start(type)` are not validated on the native side

**What the design currently says.** Plugin commands are `start(type)`, `pause()`, `resume()`, `stop()`, `discard()`, and `recover()`. Dart requests permissions, then calls `start(type)`. At most one activity may be `RECORDING` or `PAUSED`.

**Why it matters.** The service is the writer of record. If Kotlin trusts Dart for type, state, and permission checks, a buggy or replayed channel call can start a second session, write an unknown type, or discard the active track. Channel calls are in-process, so this is integrity and abuse-resistance inside the app, including after UI bugs.

**Recommendation.** Enforce the state machine in the service. Accept `type` only as `RUN` or `WALK`. Reject `start` unless fine location is granted and no session is active. Make `discard` delete only the current in-progress id. Ignore unknown methods. Persist the single-active-session rule in SQLite (partial unique index or equivalent), not only in Dart.

#### S8 — Medium — security — Mock-location and coordinate logging controls are incomplete

**What the design currently says.** Drop mock locations and stale timestamps. Ignore fixes until accuracy ≤ 20 m; then reject accuracy > 25 m. No logging policy is stated.

**Why it matters.** On API 31+, mock detection is `Location.isMock`; older devices use `isFromMockProvider`. Missing either path stores spoofed tracks. Logging lat/lon, accuracy, or snapshot payloads to logcat or crash reports copies the same sensitive trace into a second store.

**Recommendation.** Check the API-appropriate mock flag on every fix and drop mocks. Never log coordinates, sample rows, or snapshot payloads in release builds. Keep crash reports free of track data.

#### S9 — Low — security — WAL and SHM files retain deleted sample bytes

**What the design currently says.** Child rows use `ON DELETE CASCADE`. Discard and recovery are defined; secure erase is not.

**Why it matters.** `discard()` and cascade deletes leave GPS values in WAL frames, free pages, and the tile/polyline caches until checkpoint and vacuum. On a shared or lost unlocked device, that residue is still a track.

**Recommendation.** After discard or delete, checkpoint WAL (`TRUNCATE` or `FULL`) on the writer connection. Keep the database in app-private storage so residue stays inside the sandbox. Skip full-disk wipe theater; checkpointing plus sandboxing is the V1 bar.

#### S10 — Low — security — `shared_preferences` is appropriate for the listed keys

**What the design currently says.** Preferences hold unit system, last split kind/interval, and keep-screen-on. Changing a split preference never rewrites activities.

**Why it matters.** Those keys are not secrets. Putting GPS or session tokens there would be a problem; the design does not.

**Recommendation.** Keep tracks and session state out of preferences. No extra encryption layer is required for the listed keys.

#### E1 — High — efficiency — Per-sample transactions update the activity header at 1 Hz

**What the design currently says.** Each accepted sample is committed immediately. The service writes the sample and updates the activity header in one SQLite transaction. No delayed batch. At 1 Hz this limits crash loss to the in-flight fix.

**Why it matters.** One hour of recording is about 3,600 transactions, each inserting a wide `location_samples` row (two secondary indexes) and rewriting `activities` (`distanceMeters`, durations, `sampleCount`, `lastSampleSequence`, `updatedAtEpochMs`, and more). That is steady flash I/O, WAL growth, and battery cost for the whole session, including with the screen off. Immediate durability is reasonable; rewriting the full header every second is not required to bound loss to one fix.

**Recommendation.** Keep per-sample (or small-batch) sample inserts as the durability unit. Update the activity header on a slower cadence (for example every 5 s) and always on pause, resume, stop, and recover. Use WAL with `synchronous=NORMAL` unless a measured durability requirement forces `FULL`. Record the crash-loss bound if batching more than one sample.

#### E2 — High — efficiency — Detail, map, graphs, and splits load the full sample list

**What the design currently says.** Detail graphs use the raw sample series. For a long activity, Drift loads that activity’s samples ordered by `sequence` once; the split view recomputes in memory when the interval changes. When the UI returns from background, it reloads the track from Drift. Live map may keep an in-memory polyline of snapshots.

**Why it matters.** At 1 Hz, a 3-hour run is ~10,800 rows; a 6-hour walk is ~21,600. Each row carries identity, clocks, accuracies, speed, bearing, and distance fields. Hydrating full Drift objects for map, three graphs, and splits spikes memory and UI-isolate time. Reloading that list every time the recording screen returns from background repeats the cost during the session. Split recompute itself is linear and cheap once a compact projection is in memory; the load and the chart/map consumers dominate.

**Recommendation.** Query only the columns each surface needs: map `(segmentIndex, latitude, longitude)`; splits `(sequence, movingElapsedMs, cumulativeDistanceMeters, timestampEpochMs)`; pace/elevation/HR graphs their own series. Keep the split projection cached for the open activity so interval changes do not hit SQLite again. Downsample graph and overview polylines for draw; keep the full ordered series for split math. On return to live UI, append samples with `sequence > lastDrawn` instead of reloading the whole track when the process stayed alive.

#### E3 — Medium — efficiency — Dual Drift + Android SQLite access needs a single-writer contract and matching pragmas

**What the design currently says.** The recording plugin is the only component allowed to write samples during a session. Review screens read Drift. WAL lets the service writer and the Flutter reader coexist. Schema migrations are owned by Drift; the Android writer must be updated in the same change.

**Why it matters.** WAL allows one writer and concurrent readers only when both connections share lock state, busy timeout, and checkpoint rules. If Flutter writes preferences-adjacent rows, recovery updates, or a stop-path summary while the service still writes, writers serialize or fail with `SQLITE_BUSY`. A long Drift read during recording can stall checkpoints and grow the WAL. Platform vs bundled SQLite (see S2) makes this worse.

**Recommendation.** During `RECORDING`/`PAUSED`, only the service connection writes. Drift is read-only until the service marks `COMPLETED` or `discard` finishes. Set `busy_timeout` on both connections. Checkpoint from the writer after stop and after discard. Open Drift with the same WAL and foreign-key pragmas. Add a startup schema-version check so a native writer refuses to run against a Drift schema it does not match.

#### E4 — Medium — efficiency — Sample indexes are partly redundant; child tables lack lookup indexes

**What the design currently says.** `location_samples` indexes unique `(activityId, sequence)` and `(activityId, timestampEpochMs)`. `activities` indexes `startedAtEpochMs` and `status`. `heart_rate_samples` and `pause_intervals` list no indexes. Splits walk samples in order and use `movingElapsedMs` and `cumulativeDistanceMeters`.

**Why it matters.** Ordered load, recovery, and split input are satisfied by `(activityId, sequence)`. A second `(activityId, timestampEpochMs)` index doubles sample-index maintenance at 1 Hz unless a query actually filters by wall clock. Heart-rate and pause rows are fetched by `activityId` on every detail open; without an index that becomes a scan as history grows. Calendar month marks need completed activities in a `startedAtEpochMs` range; `status` alone does not order that scan well. Recovery wants the single in-progress row; a lone `status` index works at V1 cardinality but a partial unique index both speeds recovery and enforces “at most one active session.”

**Recommendation.** Keep unique `(activityId, sequence)` as the sample access path. Drop `(activityId, timestampEpochMs)` unless a concrete range query uses it. Add `(activityId, timestampEpochMs)` on `heart_rate_samples` and `(activityId, pausedAtEpochMs)` on `pause_intervals`. Add `(status, startedAtEpochMs)` on `activities` for calendar and recents. Enforce one active session with a unique partial index on `status` where status is `RECORDING` or `PAUSED`.

#### E5 — Medium — efficiency — EventChannel contract can be read as shipping the whole route every tick

**What the design currently says.** The service emits a compact snapshot: status, moving duration, distance, last coordinate, GPS lock state, and the latest accepted sample. The same section also says live UI draws the route from that snapshot. The live map may keep an in-memory polyline of snapshots received while the UI is visible.

**Why it matters.** A compact last-fix event at 1 Hz is cheap. If “draws the route from that snapshot” is implemented as the full coordinate list on every event, payload size grows linearly with session length, the Flutter codec copies it every second, and a multi-hour recording becomes a channel and GC problem. Missed events while the engine is detached are expected; the design already reloads from Drift, which is the right recovery path if the live event stays small.

**Recommendation.** Freeze the event schema as a fixed-size snapshot (status, metrics, lock, last accepted sample). Build the live polyline by appending that last sample in memory. Never put the historical coordinate array on the EventChannel. If the sink is missing, drop snapshots; do not queue an unbounded native buffer.

#### E6 — Medium — efficiency — Map and chart drawing cost is unbounded relative to sample count

**What the design currently says.** Live recording is a full-screen follow map. Detail draws the saved trace with the polyline broken at pauses. Graphs plot pace, distance, and elevation or heart rate from the raw series. `fl_chart` is the chart library.

**Why it matters.** MapLibre can draw thousands of vertices, but rebuilding a growing GeoJSON/line source every second, plus a follow-camera animation, costs CPU and battery on the recording screen. Detail with 10k–20k raw points on a phone chart produces more vertices than pixels and slows first paint. Pause-broken multi-segment lines are correct; they still need a vertex budget.

**Recommendation.** Update the live source by append, and throttle camera follows independently of the 1 Hz sample clock if needed. For detail overview, draw a simplified polyline that preserves pause gaps and endpoints; keep full resolution for split math. Downsample chart series to roughly screen width. Do not simplify the stored samples.

#### E7 — Medium — efficiency — 1 Hz GPS with `minDistance 0` stores stationary points for the whole session

**What the design currently says.** Updates every 1000 ms, `minDistance 0`. Near-stationary fixes are stored with `distanceDeltaMeters = 0` so time-interval splits remain valid. Paused periods write no samples. Rejected fixes are not stored.

**Why it matters.** Time splits need those zeros, so the row rate stays ~1 Hz whenever the session is `RECORDING`, including standing at lights. Storage is still modest (order 100–200 bytes per row plus indexes, roughly 0.5–1 MB per hour), so capacity is fine for V1. The cost is write I/O, index churn, and later full-list loads (E1, E2), not disk exhaustion. `GPS_PROVIDER` only is a battery choice already justified by track quality.

**Recommendation.** Keep 1 Hz accepted samples, including stationary zeros, as the split source of truth. Do not add a second “thinned” track table in V1. Bound cost with header-update throttling (E1), column projection (E2), and no sample writes while paused (already specified). Optionally skip storing consecutive duplicates only if time-split interpolation is proven unchanged.

#### E8 — Low — efficiency — Calendar and live recording queries are supported if they stay on the intended tables

**What the design currently says.** Summary columns on `activities` are caches for calendar and headers. Detail and splits treat samples as the source of truth. Live UI listens to the plugin event stream. Calendar marks dates with completed activities and lists that day’s runs and walks. Recovery queries `RECORDING` or `PAUSED`.

**Why it matters.** Calendar does not need `location_samples`. Live metrics do not need SQLite on the hot path. Those two choices are the main efficiency wins in the schema. They hold only if implementations actually read caches and snapshots rather than aggregating samples for the month grid or live strip.

**Recommendation.** Calendar: range-scan completed `activities` by `startedAtEpochMs`, group with `startedTimeZoneId`, never join samples. Live UI: EventChannel only. Recovery: load the active header, then that activity’s samples by `(activityId, sequence)`. Detail header: cached summary columns; load samples only for map, graphs, and splits.

#### E9 — Low — efficiency — Arbitrary split recomputation is algorithmically sound

**What the design currently says.** Splits are a pure Dart function over ordered samples using `timestampEpochMs` / `movingElapsedMs` and `cumulativeDistanceMeters`. Interval length is chosen after recording. Pause gaps are already excluded. The view recomputes in memory when the interval changes. Split rows are not stored.

**Why it matters.** A linear walk with interpolation is the right cost model: O(n) in sample count, independent of how small the chosen interval is, until the output split list itself becomes large (for example 1-second buckets on a long walk). Storing splits would not help arbitrary post-hoc intervals.

**Recommendation.** Keep splits derived. Cap or window the split table/chart when the user picks a tiny interval that would emit tens of thousands of rows. Recompute from the in-memory projection in E2. Persist nothing.

#### E10 — Low — efficiency — Notification and keep-screen-on are secondary battery costs

**What the design currently says.** Optional keep-screen-on during recording. Notification shows moving duration and distance. Filtering and DB work run off the main thread.

**Why it matters.** Updating a notification every accepted fix wakes the system UI at 1 Hz. Keep-screen-on plus a follow map dominates battery when enabled; that is a user preference, not a storage bug. Main-thread avoidance is already correctly specified.

**Recommendation.** Refresh notification text on the same slower cadence as the activity header (E1), and immediately on pause/resume/stop. Leave keep-screen-on as an explicit preference.

### Data-model findings

**Calendar.** The schema supports an efficient calendar. Completed sessions can be listed from `activities` using cached duration, distance, and pace, keyed by `startedAtEpochMs` and grouped with `startedTimeZoneId`. Samples are unnecessary for marks or day lists. The useful index is a composite `(status, startedAtEpochMs)` (E4, E8). Loading samples to paint the month grid would be the failure mode.

**Activity detail.** Header metrics can come from cached `activities` columns after stop-time recompute. Map, graphs, pause breaks, and optional heart rate require child rows for that `activityId`. `(activityId, sequence)` makes the GPS load an index range scan. `pause_intervals` and `heart_rate_samples` need `activityId` indexes (E4). Detail should not `SELECT *` all sample columns if the map and each graph need different subsets (E2).

**Live recording.** The hot path is correctly off SQLite: compact EventChannel snapshots feed the metric strip and an in-memory polyline (E5). SQLite is for durability and for reload after the UI missed events. Recovery is efficient if it reads one active `activities` row and that id’s samples in `sequence` order. Per-sample header rewrites are the live-path storage cost (E1).

**Arbitrary split recomputation.** The requirements constraint is met: each accepted sample stores time and cumulative distance, pause gaps are omitted from those cumulatives, and splits are not frozen at record time. Unique `(activityId, sequence)` supplies the ordered input. One load plus in-memory recompute is the right design (E9). Efficiency depends on projecting a slim column set and not re-querying on every interval tweak (E2).

**Indexing.** Sound: `activities.startedAtEpochMs`, unique `(activityId, sequence)`. Incomplete: child-table `activityId` indexes; calendar composite; single-active-session constraint. Questionable: `(activityId, timestampEpochMs)` on samples if every reader already loads by `sequence` (E4).

**Dual-writer Drift + Android SQLite.** The intended split—service writes during a session, Drift reads for review—is compatible with WAL. The design does not yet make that split safe: file path, SQLite library identity, foreign keys, busy timeout, checkpoint ownership, read-only Drift during recording, and schema-version agreement are unspecified (S2, E3). Two writers, or two SQLite builds, are the integrity and stall risks.

**Sample growth at 1 Hz.** Row growth is linear and acceptable for on-device V1 (E7). Stationary zeros and full-fidelity storage are justified by post-hoc time splits. The design should treat growth as a query and render problem (projection, downsampling, append-only live polyline), and as a write-amplification problem (header updates, redundant indexes, `synchronous` mode), rather than as a need to drop raw samples.

### Implementation-detail findings

**Plugin channels.** `MethodChannel` for start/pause/resume/stop/discard/recover is appropriate. Native code must own validation and the single-session rule (S7). `EventChannel` is appropriate for 1 Hz UI if the payload stays a fixed-size snapshot (E5). Channel traffic is in-process; the exported-service and notification-intent surface is the cross-app risk (S3).

**Foreground service.** A started location FGS with GPS callbacks on a `HandlerThread` and immediate `startForeground` matches the “screen off, isolate dead” constraint. Keep the service up while `PAUSED` so resume does not become a background start (S4). Specify `exported=false`, sticky-restart reattach rules, and notification actions that cannot be invoked by other apps (S3). Do all SQLite writes on the single DB writer thread already described.

**Permissions.** Fine location and API 33+ notifications are necessary and correctly identified. Add FGS permissions, refuse coarse-only grants, and keep background location undeclared (S4). Start recording only from a visible screen, as already stated.

**SQLite file access.** Name one app-private path and one SQLite build for Drift and the service (S2). Enable foreign keys on the Android connection; `ON DELETE CASCADE` is otherwise inert. Open `MODE_PRIVATE`. Exclude the db/wal/shm trio from backup (S1). After discard, checkpoint so deleted coordinates do not linger in WAL (S9).

**WAL.** WAL is the right journal mode for a service writer plus Flutter reader. Specify `busy_timeout`, writer-side checkpoints after stop/discard, and `synchronous=NORMAL` unless measurement says otherwise (E1, E3). Avoid long-lived Drift read transactions on the recording screen so checkpoints can run. WAL files are part of the backup and residue surface (S1, S9).

**EventChannel snapshot size.** The field list in the plugin-commands paragraph is compact and should be normative. The earlier sentence that live UI draws the route from the snapshot must not be implemented as a full-track event (E5). Fixed-size events stay cheap for multi-hour sessions; full-track events do not.

**Loading full sample lists.** Required for correct splits and for a faithful first implementation of detail, but only as a slim ordered projection, once per opened activity (E2). Calendar, live metrics, and notification text should never load samples. Returning to the live map should append or reload by `sequence`, not repeatedly decode every column.

**Map/polyline cost.** Live append of one vertex per accepted fix is fine; rebuilding or shipping the whole line every second is not (E5, E6). Detail should break lines at pauses as specified, and may simplify for display. Follow-camera and keep-screen-on dominate recording battery more than SQLite once writes are throttled (E10). Tile fetches remain a privacy and network cost even when the polyline itself is local (S6).
