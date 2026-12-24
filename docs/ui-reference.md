# UI reference

This is the locked visual reference for implementation. The live mockup is in `docs/ui-mockups/`.

## Direction

- Dark canvas, near-black background, dark gray cards
- One accent color for primary actions, selected states, the route line, and the highlighted overview tile
- Default accent: mint `#3DDC97`
- Accent is user-configurable, including a custom hex value
- Do not copy any third-party screenshot. Use this mockup as the reference.

## Home overview

Keep:

- Distance
- Duration
- Sessions
- Calories
- Steps

Drop from the home overview:

- Average pace
- Elevation

Pace and elevation still belong on activity detail and graphs.

Steps and calories on home are placeholder values in the mockup. A real build can show steps only when the device step counter is available, and calories only as an estimate.

## Recording

- Full-screen map representation in the mockup; production should use the real map
- No title text under the close button
- Bottom sheet with a large duration, then distance, pace, and GPS
- Pause is the accent control

## Settings

- Accent presets plus custom hex
- Units and keep-screen-on
- Privacy: on-device storage, backup off, no export in V1
