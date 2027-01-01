> Milestone: M4: First Frost · Closed: 2027-01-01

# M4: First Frost review

## Planned vs. completed

| # | Title | Type | sp: | Status |
|---|---|---|---|---|
| 29 | Crumbling branches give way underfoot | user-story | 3 | Done |
| 30 | Bee hive hazard chases the player when disturbed | user-story | 3 | Done |
| 31 | Level 4 (First Frost) playable start to finish | user-story | 5 | Done |

Points planned: 11 · Points completed: 11

## Carried over

None — everything planned for M4 shipped.

## Board health

Cards moved live as work happened, same as M1-M3. One unplanned bug (#32, no story point - a bug
fix rather than a story) landed mid-milestone: Tyler found during regular play that releasing
directional input mid-air instantly killed all horizontal momentum, and that walking off a ledge
without jumping granted a full double jump instead of the intended single midair jump. Both were
genuine core-movement bugs from M1, not specific to any M4 story, and got their own issue/branch/PR
rather than being folded into one of the three planned stories. Fixed in two rounds: the first air-
momentum pass had no decay at all (momentum lasted forever once you let go), so a second pass added
gradual air drag after Tyler's playtest feedback - consistent with the now-familiar pattern that feel
problems only show up in play, not headless testing.

## What shipped

- Crumbling branches: a platform that darkens toward a warning color after the player lands on it,
  then disables its collision and hides - resetting on the player's respawn rather than a fixed timer.
- A bee hive hazard: passive until disturbed, then a swarm chases the player's position directly
  (no pathfinding) until they're far enough away, then calms back down - the first reactive,
  player-seeking hazard, distinct from the owl's patrol and the rabbit's stationary territory.
- Level 4 (First Frost): an icy platform noticeably more slippery than M3's wet surfaces, a
  three-branch crumbling gauntlet that demands continuous movement, and a bee hive placed on the route
  to the exit rather than somewhere trivially avoidable.
- A fix for two real core-movement bugs (air momentum, double-jump ledge exploit) found through
  ordinary play rather than through any specific story's acceptance criteria.

## What's next

M5 should pick up **Level 5 (First Snowfall)** per the design doc: the finale level, combining
hazards from earlier levels (wind, owl, rabbit, rising water, slippery/icy surfaces, crumbling
branches, bees) rather than introducing new mechanics, ending at the squirrel's burrow. This is
primarily a level-assembly and pacing problem rather than a new-mechanic problem - the interesting
work is in how the combination escalates and how the ending sequence (reaching the burrow) is staged.
