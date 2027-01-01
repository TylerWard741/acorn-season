# Ending sequence: stocked burrow and credits

Issue: #39

## What it does

Reaching the exit of Level 5 (the only level where it should happen) replaces the normal
"Level Complete!" placeholder with a transition to a dedicated ending scene: a short closing shot of
the squirrel's burrow stocked with acorns while snow falls, followed by a simple credits screen.

## Scope

- **Trigger:** `exit_zone.gd` gets a new `@export var is_final_level := false`. When
  `LevelState.try_complete()` succeeds *and* `is_final_level` is true, the zone calls
  `get_tree().change_scene_to_file("res://scenes/ending.tscn")` instead of relying on the HUD's
  placeholder text. Default `false` means Levels 1-4 are unaffected. Level 5's `ExitZone` sets it to
  `true`.
- **Acorn count shown:** `LevelState` is an autoload and isn't freed on scene change, so the ending
  scene reads `LevelState.acorn_count` directly - the count from completing Level 5, since that's the
  only acorn count the game currently tracks (no cross-level cumulative bank exists, and adding one is
  out of scope here).
- **Burrow visual:** a simple greybox mound (reusing the same primitive-mesh style as every other
  level) with a dark entrance hole, and a small pile of acorns (plain `MeshInstance3D` spheres, no
  pickup logic needed) spawned procedurally at `_ready()` in a count matching `LevelState.acorn_count`,
  clustered near the entrance.
- **Snow:** a `CPUParticles3D` emitter above the scene, continuously dropping small white particles -
  reuses the winter look already established for Level 5's `WorldEnvironment`.
- **Sequence timing:** the burrow shot displays first; after a fixed delay (a `Timer`, no input
  required) the scene swaps to a full-screen credits `Control` with simple text. No animation beyond
  that swap is required per the acceptance criteria.
- **Credits content:** title, a one-line "made by" credit, engine credit, thanks-for-playing line, and
  the final acorn count. Plain `Label` nodes - no scrolling/animation needed.
- **Input:** `ending.gd` sets `Input.mouse_mode = MOUSE_MODE_VISIBLE` in `_ready()` since there's no
  gameplay camera to capture the mouse for anymore.

## Out of scope

- A main menu, "play again," or quit button - this is a greybox ending for a game that doesn't have a
  title/menu scene yet.
- Any cumulative acorn total across all 5 levels - `LevelState` only ever tracks the current level's
  count, and that's unchanged here.
- Fancy credit animation (scrolling, fading) - plain static text satisfies the acceptance criteria.

## Acceptance criteria (from #39)

- [ ] Reaching Level 5's end triggers the ending instead of a normal level-exit transition
- [ ] A closing scene/screen shows the burrow stocked with the player's acorns, snow falling
- [ ] Credits are shown after (simple/greybox text is fine)
- [ ] Verified headless and by playtest
