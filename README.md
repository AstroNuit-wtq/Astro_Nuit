# Astro_Nuit

**Autonomous offline 3D planetarium, solar system simulator and astronomy encyclopedia** for Android & iOS.

Built with **Godot 4.x** + GDScript.

## Status: Foundation (v0.1.0)

This is a working architectural foundation, not the final production product.

### Implemented
- Project structure matching the technical specification
- Splash screen (5 s video from provided blackhole plasma material — add `assets/splash/splash_blackhole_5s.mp4`)
- Offline AstronomyCore (Keplerian positions, JD, basic horizon coords, bright stars)
- TimeController with speed control
- LocationService + SettingsManager (persistent)
- Interactive Sky View (stars + planets, touch/drag, time-driven)
- Interactive 3D Solar System (educational / scientific scale toggle)
- Encyclopedia (basic cards)
- Search (local)
- Settings
- Modular architecture + documentation
- GitHub Actions template with self-cleaning principle

### Not yet (planned iterative work)
- Full high-resolution PBR planet models + rings + atmospheres
- Interactive 3D planet cutaways with layers
- Full star / constellation / deep-sky catalogs in binary form
- Accurate high-order ephemerides
- AR mode + full sensor fusion
- Complete calendar of events
- Polish, LOD, performance profiles, localization packs

## License
MIT (see LICENSE).  
Assets must follow the policy in `docs/ASSET_LICENSES.md`.

## Quick start
1. Open `project.godot` in Godot 4.3+.
2. Run the project (F5). Splash → Main → Sky / Solar System etc.

## Build
See `docs/BUILDING.md` and `.github/workflows/`.

The workflow self-cleans temporary files after success or failure as required.
