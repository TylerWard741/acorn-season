> Epic: #1 · Story: #3

# Core movement: run, jump, double jump, glide

## Scope

Extend the player controller built in #2 (walk + single jump placeholder) with the game's signature
traversal: double jump and glide, plus tuning so base movement feels responsive. All changes are
confined to `game/scripts/player.gd` and its exported tuning values — no new scenes, levels, or
hazards.

## Out of scope

- Level content, hazards, acorns, checkpoints (later stories).
- Glide-cancel tricks, jump buffering/coyote time, or other advanced feel polish beyond what's listed
  under acceptance criteria — can be revisited later if the basic version doesn't feel good enough.
- Camera smoothing beyond what #2 already provides (`SpringArm3D` + direct mouse look) — not touched
  here unless testing reveals it's actually needed.

## Functional requirements

- FR-1: The player has two jumps available before needing to touch the ground again: a first jump
  from the ground, and one additional jump while airborne. Landing (`is_on_floor()`) resets the count
  back to two.
- FR-2: Holding the `glide` action while airborne and falling slows the player's descent to a small,
  constant fall speed instead of normal gravity acceleration, for as long as the action is held and
  the player remains airborne.
- FR-3: Horizontal movement input still applies normally while gliding, so the player can steer across
  a gap during a glide.
- FR-4: Key movement constants (speed, jump velocity, glide fall speed, gravity) are `@export`ed so
  they can be tuned from the Godot inspector without editing code.

## Non-functional requirements

- NFR-1: Movement stays frame-rate independent (all changes scaled by `delta`, consistent with #2).
- NFR-2: No regressions to the existing walk/camera/single-jump behavior verified in #2.

## Acceptance criteria

- [ ] Run/turn feels responsive on the flat test scene from #2.
- [ ] Jump has a good height/arc; a second jump is available after the first and resets on landing.
- [ ] Holding glide while airborne and falling noticeably slows descent and still allows horizontal
      steering across a gap.
- [ ] Camera continues to follow smoothly without clipping through geometry (regression check on #2's
      behavior, not new work).
- [ ] Verified headless (`godot --headless --quit-after N`) with no script/parse errors.

## Open questions

None — tuning values (exact speed/jump height/glide fall speed) are implementation details to dial in
by feel, not decisions that need resolving before starting.
