extends Area3D

var _player_inside := false


func _ready() -> void:
	LevelState.acorn_collected.connect(_on_acorn_collected)


func _on_body_entered(body: Node3D) -> void:
	if not body.is_in_group("player"):
		return
	_player_inside = true
	LevelState.try_complete()


func _on_body_exited(body: Node3D) -> void:
	if not body.is_in_group("player"):
		return
	_player_inside = false


func _on_acorn_collected(_count: int, _quota: int) -> void:
	if _player_inside:
		LevelState.try_complete()
