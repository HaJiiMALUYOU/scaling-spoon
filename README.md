# 灰烬圣所 · Ashen Reliquary

A browser-native 2D metroidvania foundation focused on continuous spaces, deliberate movement, and testable physics.

## Run on Windows
Extract the project ZIP and double-click `启动游戏.bat`. It starts a local web server and opens the game in your browser. Keep the terminal window open while playing; close it to stop the server.

**Do not double-click `index.html` directly.** The project uses JavaScript ES modules, which browsers block on the `file://` protocol. If you prefer to start the server manually, run `npm start` (Node.js 20+) or `py -m http.server 4173 --bind 127.0.0.1`, then open http://127.0.0.1:4173.

## Development checks
```sh
npm test
npm run check
```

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