# NEON COAST — Open World Browser Game

An original cinematic coastal-city game prototype built with React, Vite, Three.js, and React Three Fiber.

## Current prototype features

- Cinematic landing page and in-browser game launcher
- Procedurally generated coastal city with roads, buildings, palms, ocean, sky, and lighting
- Third-person camera
- Drivable sports car and walking mode (press E to switch)
- WASD / arrow-key controls, Shift sprint, Space handbrake
- Mission checkpoints with cash rewards
- Wanted-level test control (R) and a basic pursuing police vehicle
- Moving ambient traffic vehicles
- Wandering pedestrian NPCs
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

## Controls

| Key | Action |
|---|---|
| W / A / S / D or arrows | Drive / move |
| E | Switch between car and walking |
| Shift | Sprint while walking |
| Space | Handbrake |
| R | Raise wanted level (prototype test control) |

## Development status

This is an evolving early-stage prototype, not a finished commercial-scale open-world game. Traffic and pedestrians are ambient procedural prototypes; the police pursuit is a simple follow behavior. Robust vehicle physics, road-aware navigation, collision/avoidance, character animations, mission scripting, persistent saves, audio, and multiplayer remain future milestones.
