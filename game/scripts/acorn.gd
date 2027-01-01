extends Area3D


func _on_body_entered(body: Node3D) -> void:
	if not body.is_in_group("player"):
		return
	LevelState.collect_acorn()
	queue_free()
