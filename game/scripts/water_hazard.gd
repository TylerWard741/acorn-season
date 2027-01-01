extends Area3D

@export var min_y := 0.0
@export var max_y := 3.0
@export var cycle_duration := 10.0

var _elapsed := 0.0


func _ready() -> void:
	position.y = min_y


func _physics_process(delta: float) -> void:
	_elapsed += delta
	var t := (sin(_elapsed * TAU / cycle_duration - PI / 2.0) + 1.0) / 2.0
	position.y = lerp(min_y, max_y, t)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		LevelState.apply_hazard_hit()
