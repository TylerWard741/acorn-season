> Milestone: M2: Peak Autumn · Closed: 2027-01-01

# M2: Peak Autumn review

## Planned vs. completed

| # | Title | Type | sp: | Status |
|---|---|---|---|---|
| 9 | Checkpoint and respawn system | task | 3 | Done |
| 10 | Hit consequence: drop acorns and respawn on hazard contact | user-story | 3 | Done |
| 11 | Wind gusts push the player | user-story | 2 | Done |
| 12 | Owl hazard shoos the player off branches | user-story | 3 | Done |
| 13 | Level 2 (Peak Autumn) playable start to finish | user-story | 5 | Done |

Points planned: 16 · Points completed: 16

## Carried over

None — everything planned for M2 shipped.

## Board health

Cards moved live as work happened, same as M1. One real bug found and fixed mid-milestone: the first
pass of wind gusts (#11) applied the zone's force as a direct velocity override every frame, which
caused jittery, wall-like behavior right at a zone's boundary (discovered by Tyler's playtest, not by
headless testing, which can't catch feel issues). Fixed by ramping the applied force smoothly toward
its target instead of snapping.

## What shipped

- A checkpoint/respawn system, including a fix for a real latent bug: there was no floor under the
  gaps between Level 1's platforms, so missing a jump stranded the player falling forever. Falling
  below a threshold now respawns automatically.
- A generic hit-consequence entry point (`LevelState.apply_hazard_hit()`) any hazard can call: drops
  some carried acorns and respawns the player, without the hazard needing to know how checkpoints or
  acorn tracking work internally.
- Wind gust zones that push the player horizontally while inside them, smoothly ramping in/out.
- An owl hazard that patrols back and forth and triggers the hit consequence on contact - no combat,
  matching the design doc's tone.
- Level 2 (Peak Autumn): bigger gaps than Level 1, including one gap deliberately beyond double-jump
  range that requires combining double jump and glide (or using the wind assist to simplify it), plus
  the owl as a hindrance on the far side. Tyler playtested thoroughly and confirmed the gap tuning
  worked exactly as designed on the first pass - multiple valid ways across, not one forced technique.

## What's next

M3 should pick up **Level 3 (Rainy Day)** per the design doc: slippery wet logs/rocks, rising water
hazards, and a cranky rabbit guarding its burrow. This introduces two new problems not yet touched:
altered traction/movement feel (slippery surfaces) and a hazard that isn't just a patrol-and-touch
(a rabbit "guarding" something implies some kind of territory/behavior beyond the owl's simple back-
and-forth).
