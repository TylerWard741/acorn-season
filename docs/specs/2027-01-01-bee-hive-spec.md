> Epic: #1 · Story: #30

# Bee hive hazard chases the player when disturbed

## Scope

A hive that's passive until the player gets close, then releases a swarm that chases the player
briefly and calms back down once they've either been gone too long or strayed too far - a reactive,
player-seeking hazard, distinct from the owl's fixed patrol and the rabbit's stationary territory.

## Out of scope

- Pathfinding/obstacle avoidance for the swarm - it moves straight toward the player's current
  position each frame, no navigation.
- Any persistent "aggro" across level reloads - state is purely in-memory per attempt.

## Functional requirements

- FR-1: `BeeHive` has a detection radius; entering it (while the hive is idle) starts the chase.
- FR-2: While chasing, the swarm moves toward the player's current position at `chase_speed` each
  frame.
- FR-3: The swarm gives up and returns toward the hive once the player is farther than
  `give_up_distance` away, then goes idle again once back home - ready to be disturbed again.
- FR-4: Swarm contact calls `LevelState.apply_hazard_hit()`, same entry point every other hazard uses.

## Acceptance criteria

- [ ] Hive does nothing until the player enters its detection radius.
- [ ] Once disturbed, the swarm visibly chases the player.
- [ ] Getting far enough away makes the swarm give up and head home.
- [ ] Touching the swarm triggers the hit consequence.
- [ ] Verified headless and by playtest.

## Open questions

None.
