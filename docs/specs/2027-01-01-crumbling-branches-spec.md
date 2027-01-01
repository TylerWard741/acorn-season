> Epic: #1 · Story: #29

# Crumbling branches give way underfoot

## Scope

A reusable platform that starts to crack the moment the player lands on it and falls away a short
moment later, so the player has to keep moving rather than stand on it indefinitely.

## Out of scope

- Physically simulated falling debris - on breaking, the platform just disappears (hides + disables
  collision). No RigidBody tumbling animation for this pass.
- Any new hit-consequence path - falling through/off uses the existing fall-respawn and checkpoint
  system, not LevelState.apply_hazard_hit().

## Functional requirements

- FR-1: `CrumblingPlatform` is solid and normal-looking until the player steps onto it.
- FR-2: Once stepped on, it visibly warns (material darkens/reddens) for `warning_duration` seconds,
  then becomes non-solid and hides.
- FR-3: It resets back to its intact state when the player respawns (not on a fixed timer), so a
  failed attempt doesn't leave it permanently broken for the next try. Player gets a `respawned`
  signal for this.

## Acceptance criteria

- [ ] Standing on it starts the crumble; there's a visible warning before it gives way.
- [ ] After it breaks, walking into where it was does nothing (no collision) - the player falls
      through, handled by the existing fall-respawn/checkpoint system.
- [ ] After a respawn, the platform is back to intact or ready to crumble again.
- [ ] Verified headless and by playtest.

## Open questions

None.
