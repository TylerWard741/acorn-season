extends Node
## Tracks the current level's acorn count and quota. Each level scene calls
## reset() with its own quota on _ready(), so this doubles as the shared
## "how many acorns has the player collected" source of truth for the HUD,
## the acorn pickups, and the level exit.

signal acorn_collected(count: int, quota: int)
signal level_completed(success: bool)

var acorn_count: int = 0
var quota: int = 0
var acorn_drop_amount: int = 2

var _player: Node = null


func reset(new_quota: int) -> void:
	acorn_count = 0
	quota = new_quota
	acorn_collected.emit(acorn_count, quota)


func register_player(player: Node) -> void:
	_player = player


func apply_hazard_hit() -> void:
	acorn_count = max(0, acorn_count - acorn_drop_amount)
	acorn_collected.emit(acorn_count, quota)
	if _player and _player.has_method("respawn"):
		_player.respawn()


func collect_acorn() -> void:
	acorn_count += 1
	acorn_collected.emit(acorn_count, quota)


func has_met_quota() -> bool:
	return acorn_count >= quota


func try_complete() -> bool:
	var success := has_met_quota()
	level_completed.emit(success)
	return success
