# V1 Requirements

Locked-down user requirements for the first public version of this open-source Android activity tracking app.

Status: **V1 scope is locked.** Items in [Open questions / TBD](#open-questions--tbd) are intentionally unresolved and will be filled in later.

---

## 1. Product vision

This project is an open-source, local-first Android app for recording runs and walks.

- **Open source.** The app is developed in the open and intended for public use and contribution.
- **Self-hosted on the user's own infrastructure.** The product direction is that any future networked features, if added after V1, belong on infrastructure the user controls. V1 itself does not require a server.
- **No backend dependency for V1.** Recording, storage, review, and metrics all work with the phone alone. The app must remain fully usable offline after install.
- **All data stored locally on the phone.** Activities, GPS traces, and derived metrics live on the device. Nothing is uploaded by the app in V1.
- **Own identity.** The interface should feel polished and modern, in the spirit of well-designed fitness apps, while remaining visually and verbally distinct. Public materials describe the product in its own terms: activity tracking, run and walk recording, and the project's own name.

V1 is a personal recording and review tool. It is not a social network, a coaching platform, or a cloud fitness service.

---

## 2. V1 scope — in

The following capabilities are required for V1.

### 2.1 Run recording

- The user can start, pause, resume, and stop a **run**.
- Recording is **GPS-based**.
- Recording continues while the app is in the background or the screen is off, using an Android **foreground service** with a persistent notification.

### 2.2 Walk recording

- The user can start, pause, resume, and stop a **walk**.
- Recording is **GPS-based**.
- Recording continues while the app is in the background or the screen is off, using an Android **foreground service** with a persistent notification.

Run and walk are the only activity types in V1. The recording flow may share implementation, but the user chooses run or walk before or at the start of a session, and the saved activity retains that type.

### 2.3 Local persistence

- Every completed (and, as needed for recovery, in-progress) activity is stored **on the device**.
- Persistence includes the activity record and its **GPS data**.
- Recorded data survives app restarts and device reboots.
- The user can review previously recorded activities without a network connection.

### 2.4 Calendar view

- The app provides a **calendar view** of recorded activities.
- The user can see which dates have recorded runs or walks and open an activity from that view.

### 2.5 Graphs and metrics

For recorded runs and walks, the app shows graphs and metrics. All of the following are **fully unlocked**. There is no paywall, subscription, trial gate, or premium tier.

Required metrics:

- **Pace**
- **Distance**
- **Duration**
- **Elevation**, when elevation data is available
- **Heart rate**, when heart-rate data is available

Graphs present these metrics over the course of the activity where the underlying data exists. If elevation or heart rate is unavailable for a recording, the app omits those series rather than blocking the rest of the review.

### 2.6 Activity detail screen

- After a recording ends, the user lands on an **activity detail screen** for that session.
- The same detail screen is reachable later from history, including the calendar view.
- The detail screen presents the activity's map (when a GPS trace exists), summary metrics, and graphs.
- From this screen, the user can open the post-activity detailed metrics and graph view described in section 2.7.

### 2.7 Post-activity detailed metrics and graph view

- After an activity is recorded, the user can open a **detailed metrics and graph view** for that run or walk.
- The split view is **fully configurable after recording**. The user chooses any **distance interval** or any **time interval**.
- The view supports both directions: **time-per-distance** (for example pace per split) and **distance-per-time** (for example distance covered per time bucket).
- The user derives these metrics from the recorded samples. The app does not hardcode particular split intervals.
- The purpose is detailed insight into pacing, including how the run or walk commenced and how pace changed over the session.
- Splits are available for previously recorded activities as well as immediately after a session ends.

### 2.8 Minimal configuration

V1 includes a small settings surface, limited to what recording and review need:

- **Units** (for example metric vs imperial for distance, pace, and elevation)
- **Split interval** for the post-activity view (any distance or time interval, chosen after recording)
- **Recording preferences**, if needed for a usable V1 (for example keeping the screen on, or similar session options)

Configuration stays minimal. V1 does not include account, sync, sharing, or notification-social settings.

---

## 3. V1 scope — explicitly out

The following are out of scope for V1 and must not be designed, stubbed as product features, or implied in the UI.

### 3.1 No social features

- No activity feed
- No followers or following
- No kudos, likes, or reactions
- No comments

### 3.2 No chat or messaging

- No direct messages
- No group chat
- No in-app messaging of any kind

### 3.3 No other workout types

V1 supports **run** and **walk** only. The following are out of scope:

- Cycling
- Swimming
- Hiking
- Any other sport or workout type

### 3.4 No backend, cloud sync, or accounts

- No backend service required to use the app
- No cloud sync
- No user account system
- No sign-in, sign-up, or remote profile

### 3.5 No third-party integrations

- No import from or export to other fitness platforms or devices as a V1 product feature
- No third-party login
- No connected-app marketplace

Heart-rate display in V1 applies only when heart-rate data is available to the app. How that data is obtained is a later technical decision; it is not a license to add third-party platform integrations in V1.

---

## 4. UX principles

- **Clean, modern, minimal.** The interface should be uncluttered, with a clear path to start a run or walk, review the current session, and open past activities.
- **Dark and light theme support** is preferred. The app should remain readable and consistent in both appearances.
- **Maps during and after recording.** While a run or walk is being recorded, and on the activity detail screen afterward, the app shows the route on a map.
- **Open-source map tiles.** Map display uses open-source map tiles. V1 must not depend on a proprietary maps SDK as a product requirement.
- **Local-first feedback.** Recording state, GPS status, and saved results should be obvious without requiring a network.
- **No locked features.** Metrics, graphs, maps, and history available in V1 are available to every user of the app.

---

## 5. Open questions / TBD

Left blank on purpose, except for the data-model constraint below. Remaining design is to be filled in later.

### 5.1 Data model

The data model must retain **per-sample timestamps and distances** so arbitrary distance or time intervals can be computed **post-hoc**, rather than only at fixed intervals recorded during the session.

### 5.2 Tech stack decisions

### 5.3 Split / lap computation details

---

## Document control

| Item | Value |
| --- | --- |
| Version | V1 requirements |
| Scope status | Locked, except section 5 |
| Platform | Android |
| Data residency | On device only |
