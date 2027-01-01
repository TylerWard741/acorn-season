> Epic: #1 · Story: #10

# Hit consequence: drop acorns and respawn on hazard contact

## Scope

A single entry point any hazard (owl, wind, future hazards) can call when it catches the player:
drops a tunable number of carried acorns and respawns the player at their last checkpoint, per the
design doc's "real cost, never a hard fail state."

## Out of scope

- The hazards themselves (owl is #12, wind is #11) — they just need to call the entry point this adds.
- Any on-hit feedback (screen flash, sound, knockback) — not part of the design doc's requirements for
  this, can be added later as polish.

## Functional requirements

- FR-1: `LevelState.apply_hazard_hit()` drops `acorn_drop_amount` acorns (floored at 0, never negative)
  and respawns the player, in one call hazards can make without knowing how checkpoints or acorn
  tracking work internally.
- FR-2: `acorn_drop_amount` is a single tunable value, not duplicated math in each hazard script.

## Non-functional requirements

- NFR-1: Relies on `body_entered`-style contact (one event per entry), not continuous per-frame
  overlap checks, so a hazard can't drain all acorns in one sustained touch.

## Acceptance criteria

- [ ] Calling `LevelState.apply_hazard_hit()` drops acorns (HUD updates) and respawns the player at
      their last checkpoint.
- [ ] Drop amount doesn't go below 0 acorns.
- [ ] Verified headless and by a manual trigger (temporary test hookup, since no hazard exists yet to
      call this for real).

## Open questions

None.
