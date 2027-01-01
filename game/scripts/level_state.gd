extends Node
## Tracks the current level's acorn count and quota. Each level scene calls
## reset() with its own quota on _ready(), so this doubles as the shared
## "how many acorns has the player collected" source of truth for the HUD,
## the acorn pickups, and the level exit.

signal acorn_collected(count: int, quota: int)
signal level_completed(success: bool)

var acorn_count: int = 0
var quota: int = 0


func reset(new_quota: int) -> void:
	acorn_count = 0
	quota = new_quota
	acorn_collected.emit(acorn_count, quota)


func collect_acorn() -> void:
	acorn_count += 1
	acorn_collected.emit(acorn_count, quota)


func has_met_quota() -> bool:
	return acorn_count >= quota


func try_complete() -> bool:
	var success := has_met_quota()
	level_completed.emit(success)
	return success
