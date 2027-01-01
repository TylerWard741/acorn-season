extends Area3D


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("set_checkpoint"):
		body.set_checkpoint(global_position)
