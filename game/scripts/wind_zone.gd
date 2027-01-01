extends Area3D

@export var force := Vector3(6.0, 0.0, 0.0)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("set_wind_force"):
		body.set_wind_force(force)


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player") and body.has_method("set_wind_force"):
		body.set_wind_force(Vector3.ZERO)
