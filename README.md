# NEON COAST — Open World Browser Game

An original cinematic coastal-city game prototype built with React, Vite, Three.js, and React Three Fiber.

## Current prototype features

- Cinematic landing page and in-browser game launcher
- Procedurally generated coastal city with roads, buildings, palms, ocean, sky, and lighting
- Third-person camera
- Drivable sports car with throttle, reverse, braking, drag, speed-sensitive steering, and handbrake grip reduction
- Walking mode (press E to switch)
- WASD / arrow-key controls, Shift sprint, Space handbrake
- Four rotating missions with distinct objectives and cash rewards
- Vehicle garage with four selectable cars and in-game purchases
- Wanted-level test control (R) and a steering police pursuit that accelerates toward the player and slows the player at close range
- Moving ambient traffic that adjusts its lane position and slows near the player
- Approximate building collision with axis-slide response for the player
- Wandering pedestrians that try to step away from the player
- Mini-map, speed, cash and wanted HUD
- Day/night presentation toggle

## Run locally

Requires Node.js and npm.

```bash
npm install
npm run dev
```

Production build:

```bash
npm run build
npm run preview
```

GitHub Actions runs `npm install` and `npm run build` on pushes and pull requests targeting `main`.

## Controls

| Key | Action |
|---|---|
| W / A / S / D or arrows | Drive / move |
| E | Switch between car and walking |
| Shift | Sprint while walking |
| Space | Handbrake |
| R | Raise wanted level (prototype test control) |
| GARAGE button | Open the garage, buy cars, and switch your selected vehicle |

## Development status

This is an evolving early-stage prototype, not a finished commercial-scale open-world game. Driving now has arcade-style acceleration, reverse, braking, drag, speed-sensitive steering, and a handbrake grip reduction; it is not a full rigid-body simulation. Pedestrians make a simple local avoidance adjustment around the player. Police steer and accelerate toward the player, but do not yet use road-aware pathfinding or sophisticated pursuit tactics. Traffic still follows simple looping lanes. Building collision is currently an approximate axis-aligned box check, not a full physics engine; traffic avoidance is a local player-distance response, not full multi-car lane planning. Vehicle-to-vehicle collision, robust road-aware navigation, character animations, mission scripting beyond the four checkpoint objectives, persistent saves, audio, and multiplayer remain future milestones. Garage purchases and mission progress reset when the game is reloaded.
