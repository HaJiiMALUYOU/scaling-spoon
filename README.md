# 灰烬圣所 · Ashen Reliquary

A browser-native 2D metroidvania foundation focused on continuous spaces, deliberate movement, and testable physics.

## First playable slice
- Canvas 2D rendering, with no runtime framework dependency.
- Fixed-step simulation at 120 Hz.
- Player acceleration, air control, jump buffering, coyote time, and smooth camera follow.
- One-way stair treads intended to support landing while preserving the underpass.
- Continuous spatial layout: 庭心 above 燃灰井, joined by a physical shaft; no portals or scene teleports.
- Node built-in regression tests and GitHub Actions quality gate.

## Run
Requires Node.js 20+.

```sh
npm test
npm run check
npm start
```
Open http://localhost:4173.

## Controls
A/D or arrow keys: move; Space/W/Up: jump; M: map; Esc: close map.

## Quality rules
1. No feature is complete without reproducible test evidence.
2. Keep simulation fixed-step and independent of rendering frame rate.
3. Stair treads are one-way landing surfaces, not full-height blocks; underpass is intentional.
4. Region transitions are continuous spatial connections, never portal/teleport/black-screen handoffs.
5. Every physics change adds or updates regression tests.
6. Keep main releasable; isolate risky changes.

## Known limitations
This is a foundation slice, not a content-complete game. Browser playtesting is still required for the shaft, bidirectional traversal, and stair behavior. Visuals are procedural placeholders. Final art, animation, combat, audio, save system, inventory, and browser-level automation are not implemented.