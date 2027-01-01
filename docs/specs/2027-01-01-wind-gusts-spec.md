> Epic: #1 · Story: #11

# Wind gusts push the player

## Scope

A `WindZone` area that applies a configurable horizontal force to the player while they're inside it,
for Level 2's bigger gaps (#13) to use.

## Out of scope

- Vertical wind/updrafts — not needed by the design doc, and would interact awkwardly with the
  jump/gravity/glide code's management of vertical velocity. Horizontal only.
- Visual wind effects (particles, swaying foliage) — greybox for now, matches Level 1/2's art approach.

## Functional requirements

- FR-1: `WindZone` (`Area3D`) has an exported horizontal force vector, applied to the player for as
  long as they remain inside it.
- FR-2: Wind is treated as a direct horizontal velocity offset (added into the existing movement
  calculation), not an accelerating force — simpler and more predictable to design gaps around.
- FR-3: Works combined with double jump and glide — those only ever touch `velocity.y`, so horizontal
  wind composes cleanly with both.

## Acceptance criteria

- [ ] Standing in a wind zone pushes the player sideways/forward at a noticeable, configurable rate.
- [ ] Leaving the zone removes the force immediately (no lingering push).
- [ ] Jumping, double-jumping, or gliding while in a wind zone still works, with wind applied on top.
- [ ] Verified headless and by playtest.

## Open questions

None.
