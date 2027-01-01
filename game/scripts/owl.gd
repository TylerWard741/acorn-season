extends Area3D

@export var patrol_distance := 5.0
@export var patrol_speed := 2.0

var _start_position: Vector3
var _direction := 1.0


func _ready() -> void:
	_start_position = position


func _physics_process(delta: float) -> void:
	position.x += _direction * patrol_speed * delta
	var offset := position.x - _start_position.x
	if absf(offset) >= patrol_distance:
		_direction *= -1.0
		position.x = _start_position.x + patrol_distance * signf(offset)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		LevelState.apply_hazard_hit()
