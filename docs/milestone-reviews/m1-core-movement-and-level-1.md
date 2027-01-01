> Milestone: M1: Core movement & Level 1 · Closed: 2026-12-31

# M1: Core movement & Level 1 review

## Planned vs. completed

| # | Title | Type | sp: | Status |
|---|---|---|---|---|
| 2 | Set up Godot 4 project scaffold | task | 2 | Done |
| 3 | Core movement feels good: run, jump, double jump, glide | user-story | 5 | Done |
| 4 | Level 1 (Early Autumn) playable start to finish | user-story | 5 | Done |

Points planned: 12 · Points completed: 12

## Carried over

None — everything planned for M1 shipped.

## Board health

Cards moved live as work actually happened (To Do -> In Progress on branch creation, -> In Review on
PR open, -> Done on merge) for all three issues, not batched at the end. One process gap found and
fixed along the way: merging a feature PR into `develop` (not the repo's default branch, `main`) does
not auto-close the linked issue via the PR's "Closes #n" — that only fires on merges to the default
branch. Closed #2, #3, and #4 manually after each merge instead; noted for every future project using
this workflow.

## What shipped

- A Godot 4 project with a code-driven input map (move/jump/glide for keyboard + gamepad).
- Player movement: run, double jump, and glide with a 3rd-person camera (`SpringArm3D` keeps it from
  clipping through geometry), all key tuning values exposed as `@export` for inspector tweaking.
- Level 1 (Early Autumn): a 4-platform greybox path with gaps sized to need increasing skill (plain
  jump up through glide-assisted), 7 acorns (quota 5, so 2 are optional), a live HUD counter, and an
  exit zone that reports success/failure based on the quota. Tyler playtested the full path and
  confirmed it plays well.
- Along the way: the player was extracted into a reusable `scenes/player.tscn` instead of duplicating
  its node tree into every scene that needs it.

## What's next

M2 should pick up the next seasonal level per the design doc: **Peak Autumn** — bigger gaps, wind
gusts, and the first hazard (a territorial owl that shoos the player off branches). That introduces
the project's first hazard/enemy system and first environmental-force mechanic (wind), both new
problems not yet touched in M1.
