extends Node3D

@export var chase_speed := 4.0
@export var give_up_distance := 12.0

@onready var swarm: Area3D = $Swarm

var _player: Node3D = null
var _home_position: Vector3
var _state := "idle"


func _ready() -> void:
	_home_position = swarm.global_position
	swarm.visible = false
	swarm.monitoring = false


func _on_detection_zone_body_entered(body: Node3D) -> void:
	if _state == "idle" and body.is_in_group("player"):
		_player = body
		_state = "chasing"
		swarm.visible = true
		swarm.monitoring = true


func _on_swarm_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		LevelState.apply_hazard_hit()


func _physics_process(delta: float) -> void:
	match _state:
		"chasing":
			var target := _player.global_position
			swarm.global_position = swarm.global_position.move_toward(target, chase_speed * delta)
			if swarm.global_position.distance_to(target) > give_up_distance:
				_state = "returning"
		"returning":
			swarm.global_position = swarm.global_position.move_toward(_home_position, chase_speed * delta)
			if swarm.global_position.distance_to(_home_position) < 0.2:
				swarm.global_position = _home_position
				swarm.visible = false
				swarm.monitoring = false
				_state = "idle"
