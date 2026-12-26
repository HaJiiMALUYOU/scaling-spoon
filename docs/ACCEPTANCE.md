# Acceptance & Regression Checklist

Status labels: **Confirmed by automated test**, **Needs browser playtest**, **Not implemented**. A passing unit test is not player-facing acceptance.

## Movement and collision
- [x] Player lands on a flat floor without sinking (automated test).
- [x] Jump input launches the player when grounded (automated test).
- [x] Player respects horizontal world bounds (automated test).
- [x] Player can walk completely beneath a one-way tread (automated test).
- [x] Player can jump from lower floor onto a tread (automated test).
- [ ] Verify movement at different frame rates and after frame stalls (browser test).
- [ ] Verify corners, wall sliding, ceiling hits, repeated jumps, and narrow ledges (browser test + more unit tests).

## World connection and camera
- [ ] Walk from the Inner Court into the physical shaft without a trigger, teleport, or scene reload.
- [ ] Fall through the shaft while the camera follows continuously.
- [ ] Environment transitions naturally as the player descends.
- [ ] Arrive safely in the Cinder Well on a deliberate landing surface.
- [ ] Return by climbing the designed stair route; no automatic fall-back.
- [ ] Open/close the map without pausing, teleporting, or resetting simulation.

## Content and presentation
- [ ] Final environment art and coherent regional visual identity.
- [ ] Character animation, combat feel, enemy archetypes, and boss patterns.
- [ ] Character-specific abilities and unlock progression.
- [ ] Item rarity, upgrades, materials, inventory, and save/load.
- [ ] Audio, accessibility, performance, and responsive UI.

## Release gate
A feature is complete only when relevant automated tests pass, browser playtest passes, regression checklist is updated, and remaining limitations are explicitly recorded.