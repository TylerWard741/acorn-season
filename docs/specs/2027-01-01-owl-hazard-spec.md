> Epic: #1 · Story: #12

# Owl hazard shoos the player off branches

## Scope

A territorial owl that patrols back and forth and, on catching the player, triggers the
hit-consequence system from #10 - per the design doc's "grumpy wildlife, non-combat" tone, this is a
shoo, not an attack.

## Out of scope

- Any chase/pursuit AI - simple back-and-forth patrol only, matching the design doc's scope for this
  hazard.
- Visual/animation polish (wing flapping, swoop animation) - a greybox shape for now, same as every
  other level asset so far.

## Functional requirements

- FR-1: The owl moves back and forth along a straight patrol path between two points, reversing
  direction at each end.
- FR-2: Catching the player (entering the owl's detection area) calls
  `LevelState.apply_hazard_hit()` - the same entry point #10 built, so the owl doesn't need its own
  drop/respawn logic.

## Acceptance criteria

- [ ] Owl visibly patrols back and forth without manual input.
- [ ] Walking into the owl's path triggers the hit consequence (acorns drop, player respawns).
- [ ] Verified headless and by playtest.

## Open questions

None.
