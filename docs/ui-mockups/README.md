# UI mockups

Clickable Flutter mockups for the V1 activity tracking app. Placeholder data only: no GPS service and no database.

## Screens

- **Home** — start a run or walk, GPS-ready status, recent activities
- **Recording** — live placeholder map, timer, pause/resume/stop
- **History** — December calendar with marked days and that day's activities
- **Detail** — saved route, summary stats, optional elevation and heart rate
- **Splits** — choose any distance or time interval and either split direction
- **Settings** — units, default split, keep screen on, privacy (local-only, backup off)

## Run

```bash
export PATH="$HOME/flutter/bin:$PATH"
cd /home/shubh/code/onyourleft/docs/ui-mockups
flutter pub get
flutter run -d chrome
```
