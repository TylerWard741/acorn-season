> Epic: #1 · Task: #9

# Checkpoint and respawn system

## Scope

A reusable checkpoint that becomes the player's active respawn point on contact, a `respawn()` entry
point on the player other systems (hazards, later) can call, and a fix for a real gap that's existed
since Level 1 shipped: there's currently no floor under the gaps between platforms, so missing a jump
strands the player falling forever with no recovery. Falling below a threshold now triggers a respawn
automatically, which also doubles as the "trigger a respawn manually" test case from #9's acceptance
criteria (the player decides to fall on purpose).

## Out of scope

- The hit-consequence system itself (dropping acorns on hazard hit) — that's #10, which will call the
  `respawn()` this issue adds.
- Any visual/audio feedback on respawn (fade, sound) — plain teleport-back is enough for now.

## Functional requirements

- FR-1: A `Checkpoint` scene (`Area3D`) becomes the player's active respawn point when the player
  enters it.
- FR-2: The player has a `respawn()` method that resets position to the last active checkpoint and
  clears velocity/jump state.
- FR-3: The player's initial spawn position counts as the first checkpoint, so respawning before
  touching any checkpoint still works.
- FR-4: Falling below a configurable Y threshold triggers `respawn()` automatically.
- FR-5: Level 1 gets a checkpoint near its start, exercising the system even before any hazard exists.

## Non-functional requirements

- NFR-1: `respawn()` is a single method other systems can call without needing to know how checkpoints
  are tracked internally.

## Acceptance criteria

- [ ] Touching a checkpoint updates the player's respawn point (verified by respawning afterward).
- [ ] Falling off a platform respawns the player at the last checkpoint instead of falling forever.
- [ ] Verified headless (no script/parse errors) and by playtest.

## Open questions

None.
