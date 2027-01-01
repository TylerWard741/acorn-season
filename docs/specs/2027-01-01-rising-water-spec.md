> Epic: #1 · Story: #21

# Rising water is a hazard

## Scope

A water hazard whose surface height oscillates smoothly between a low and high point over time - a
standing environmental threat, not something the player triggers. Touching the water calls the same
hit-consequence entry point every other hazard uses.

## Out of scope

- Any swimming mechanic - touching the water is purely a hazard trigger, not a traversable surface.
- Tying the cycle to anything other than elapsed time (e.g. no player-position-based triggering).

## Functional requirements

- FR-1: `WaterHazard` (`Area3D`) smoothly oscillates its surface height between `min_y` and `max_y`
  over `cycle_duration` seconds, continuously (rise, fall, repeat) rather than a one-shot flood - so
  it's a recurring threat a level can be built around, not a single scripted event.
- FR-2: Touching the water calls `LevelState.apply_hazard_hit()`.

## Acceptance criteria

- [ ] The water's height visibly rises and falls on its own over time, no player input involved.
- [ ] Touching the water while it's risen high enough to reach the player triggers the hit
      consequence.
- [ ] Verified headless and by playtest.

## Open questions

None.
