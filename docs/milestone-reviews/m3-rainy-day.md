> Milestone: M3: Rainy Day · Closed: 2027-01-01

# M3: Rainy Day review

## Planned vs. completed

| # | Title | Type | sp: | Status |
|---|---|---|---|---|
| 20 | Slippery surfaces reduce player traction | user-story | 3 | Done |
| 21 | Rising water is a hazard | user-story | 3 | Done |
| 22 | Rabbit guards its burrow | user-story | 2 | Done |
| 23 | Level 3 (Rainy Day) playable start to finish | user-story | 5 | Done |

Points planned: 13 · Points completed: 13

## Carried over

None — everything planned for M3 shipped.

## Board health

Cards moved live as work happened, same as M1 and M2. One real tuning problem found and fixed across
two playtest rounds on #20: the first pass used a flat catch-up rate regardless of a zone's `traction`
value (the exported field did nothing beyond an on/off switch) and decelerated to a stop in ~0.6s,
which barely read as slippery. Fixed by actually scaling the rate by `traction`. The second round found
that coasting-to-a-stop and turning-around felt equally sluggish even after that fix, because
reversing direction covers twice the speed range a stop does at the same rate — fixed by giving active
steering its own faster rate, leaving the coast feel untouched. Both fixes came from Tyler's playtest
descriptions, not headless testing, consistent with the pattern from M2's wind-jitter bug: feel
problems only show up in play.

## What shipped

- Slippery surfaces: a `traction` value on the player that, below 1.0, blends horizontal velocity
  toward its target instead of snapping — with separate coast and turn rates so sliding to a stop and
  steering can be tuned independently.
- A rising water hazard that oscillates its surface height on a smooth cycle rather than a one-shot
  flood, sharing the same `LevelState.apply_hazard_hit()` entry point as every other hazard.
- A rabbit hazard that's stationary rather than patrolling — the first hazard that's purely territorial
  rather than a moving obstacle, per the design doc's "guarding its burrow."
- Level 3 (Rainy Day): a slippery platform placed right before a gap so losing control has a real
  consequence, a low causeway that's only safe to cross at low tide, and a rabbit guarding part of a
  wider platform that the player routes around. Tyler playtested and confirmed all three pieces worked
  as intended on the first pass.

## What's next

M4 should pick up **Level 4 (First Frost)** per the design doc: icy platforms (reduced traction —
reuses the slippery-surface mechanic from M3, just tuned more slippery), crumbling frost-covered
branches (a new mechanic: a platform that gives way after the player stands on it), and buzzing bees
disturbed from a hive (a new hazard). Icy platforms need no new story since the mechanic already
exists; crumbling branches and bees are the two genuinely new pieces, plus the level-assembly story
itself.
