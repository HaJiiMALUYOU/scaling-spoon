# Technical Architecture — Ashen Reliquary

## Current implementation
- Runtime: browser-native HTML/CSS/JavaScript ES modules; Canvas 2D renderer.
- Simulation: deterministic fixed timestep (120 Hz), decoupled from requestAnimationFrame rendering.
- Physics: world-space rectangles, horizontal resolution followed by vertical landing resolution, one-way platform tops.
- Camera: exponential smoothing with world-bound clamping.
- World: one continuous coordinate space; the Inner Court is above the Cinder Well and a physical shaft occupies the connecting region.
- Tests: Node.js built-in test runner; GitHub Actions runs regression tests and syntax checks.

## Non-negotiable world rules
1. Region boundaries are metadata, not teleport triggers.
2. The shaft is physical navigable space. The player crosses it in world coordinates.
3. Camera movement follows continuously; no scene reload or fade-to-black at region boundaries.
4. Stair treads are one-way landing planes, never full-height side walls or ceilings. The lower passage remains traversable.
5. Return from the Cinder Well uses a designed physical route such as stairs, not an automatic fall-back or portal.

## Dependency order
1. Input and movement state.
2. Collision and platform geometry.
3. Camera and continuous world coordinates.
4. Traversal and level geometry.
5. Combat and enemy state machines.
6. Items, inventory, persistence, and UI.
7. Art/audio production integrated against stable gameplay.

## Change protocol
- Use focused branches for risky changes.
- State root cause and intended behavior before implementation.
- Add a failing regression test before fixing a reproduced defect where practical.
- Implement the smallest coherent change; do not stack positional patches over unknown collision behavior.
- Run `npm test` and `npm run check`.
- Browser-playtest visual, input, and camera behavior; unit tests alone do not prove feel.
- Record evidence and known limitations. Never label untested work complete.

## Known limits
This is an initial foundation, not a production-ready engine. Collision resolution needs more complete treatment of corners, moving platforms, slopes, drop-through, and simultaneous contacts. Browser automation is not configured. Shaft traversal and stair interaction still need hands-on playtesting.