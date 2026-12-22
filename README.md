# NEON COAST — Open World Browser Game

An original cinematic coastal-city game prototype built with React, Vite, Three.js, and React Three Fiber.

## Current prototype features

- Cinematic landing page and in-browser game launcher
- Expanded 15×15 procedural coastal-city block layout with a denser downtown, wider road grid, road markings, intersection details, palms, ocean, sky, and lighting
- More detailed third-person player avatar with simple limb animation
- Third-person camera
- Drivable sports car with throttle, reverse, braking, drag, speed-sensitive steering, and handbrake grip reduction
- Walking mode (press E to switch)
- WASD / arrow-key controls, Shift sprint, Space handbrake
- Four rotating missions with a mission-selection board and cash rewards
- Player profile with editable name, wallet, mission count, owned vehicles and engine level
- Three independent local save slots
- Optional Supabase email/password accounts and cloud save synchronization when configured
- Interactive 3D vehicle showroom with orbit/zoom previews
- Sequential mission campaign with locked objectives and one-time mission rewards
- Automatic local-browser saving for player progress, purchases and upgrades
- Three engine tuning upgrades that improve acceleration and top speed
- Vehicle garage with four cars, purchase/ownership tracking and selection
- Escape key closes open profile, mission and garage panels
- Wanted-level test control (R) and a steering police pursuit that accelerates toward the player and slows the player at close range
- Moving ambient traffic that adjusts its lane position and slows near the player
- Approximate building collision with axis-slide response for the player
- Wandering pedestrians that try to step away from the player
- Mini-map, speed, cash and wanted HUD
- Day/night presentation toggle

## Run locally

Requires Node.js and npm. Supabase is optional; the game works with local saves without it.

```bash
npm install
cp .env.example .env.local
# Add Supabase project URL and anon key to .env.local (optional)
npm run dev
```

Production build:

```bash
npm run build
npm run preview
```

GitHub Actions runs `npm install` and `npm run build` on pushes and pull requests targeting `main`.

## Optional cloud accounts

1. Create a Supabase project.
2. Copy `.env.example` to `.env.local` and set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.
3. Run the SQL in `supabase/schema.sql` in the Supabase SQL editor.
4. Enable Email authentication in Supabase Auth. For production, configure your allowed redirect URLs and email confirmation settings.
5. Deploy the same environment variables in your hosting provider.

Cloud saves are stored per authenticated user and save slot. Row Level Security policies restrict reads and writes to the owning user. Never put a Supabase service-role key in browser environment variables. Without credentials, the game uses three local browser save slots only. Cloud sync has not been connected to a live Supabase project as no project credentials were supplied.

## Controls

| Key | Action |
|---|---|
| W / A / S / D or arrows | Drive / move |
| Page Up / Page Down | Accelerate / brake while driving |
| Page Right | Steer right while driving |
| E | Switch between car and walking |
| Shift | Sprint while walking |
| Space | Handbrake |
| R | Raise wanted level (prototype test control) |
| GARAGE button | Open the garage, buy owned/unowned cars, and switch vehicles |
| PROFILE button | View and edit your player profile |
| MISSIONS button | Select an active mission |
| ESC | Close open panels |


## Development status

This is an evolving early-stage prototype, not a finished commercial-scale open-world game. The expanded city branch is still built from procedural Three.js geometry; it does not yet contain photorealistic scanned buildings, licensed vehicle models, a motion-captured human character, or a full authored city asset pack. The player avatar has a simple procedural limb animation rather than a production character rig. Driving now has arcade-style acceleration, reverse, braking, drag, speed-sensitive steering, and a handbrake grip reduction; it is not a full rigid-body simulation. Pedestrians make a simple local avoidance adjustment around the player. Police steer and accelerate toward the player, but do not yet use road-aware pathfinding or sophisticated pursuit tactics. Traffic still follows simple looping lanes. Building collision is currently an approximate axis-aligned box check, not a full physics engine; traffic avoidance is a local player-distance response, not full multi-car lane planning. Vehicle-to-vehicle collision, robust road-aware navigation, character animations, mission scripting beyond the four checkpoint objectives, audio, multiplayer, and production account management (password reset, provider login, and account deletion) remain future milestones. Player progress is saved in browser localStorage on the same browser/device; clearing site data or switching browsers/devices will not transfer it. The Supabase account and cloud-save integration is connected to the Neon Coast Studio project. The `player_saves` table and per-user RLS policies have been applied to the live database. The frontend uses the project's public publishable key; database access is restricted by RLS. Configure allowed redirect URLs and email confirmation settings in Supabase Auth before production deployment.
