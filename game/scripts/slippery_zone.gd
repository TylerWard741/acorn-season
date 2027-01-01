extends Area3D

@export var traction := 0.15


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("set_traction"):
		body.set_traction(traction)


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("set_traction"):
		body.set_traction(1.0)
