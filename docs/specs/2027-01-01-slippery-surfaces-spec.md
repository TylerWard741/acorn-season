> Epic: #1 · Story: #20

# Slippery surfaces reduce player traction

## Scope

A reusable slippery-surface marker that slows how fast the player's horizontal velocity catches up to
their movement input while inside it, so momentum carries through turns/stops instead of the normal
instant response.

## Out of scope

- Any visual indication (wet shader, particle drips) - greybox for now.
- Vertical slipperiness or anything affecting jump height - horizontal catch-up rate only.

## Functional requirements

- FR-1: The player has a `traction` value (default 1.0 = today's instant response). While below 1.0,
  horizontal velocity moves toward the target (input + wind) via `move_toward` at
  `slippery_acceleration` instead of snapping directly to it.
- FR-2: A `SlipperyZone` (`Area3D`) sets the player's traction low on entry and restores it to 1.0 on
  exit.
- FR-3: At `traction = 1.0`, behavior is pixel-for-pixel identical to before this change (direct
  assignment), so there's no regression to Levels 1-2's already-tuned movement.

## Acceptance criteria

- [ ] Standing in a slippery zone and changing direction noticeably slides/carries momentum instead of
      snapping.
- [ ] Leaving the zone returns to instant response immediately.
- [ ] Jump, double jump, glide, and wind all still work normally while on a slippery surface.
- [ ] Verified headless and by playtest.

## Open questions

None.
