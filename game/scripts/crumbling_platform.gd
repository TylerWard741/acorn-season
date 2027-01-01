extends Node3D

@export var warning_duration := 1.2
@export var warning_color := Color(0.75, 0.2, 0.15)

@onready var solid: StaticBody3D = $Solid
@onready var collision_shape: CollisionShape3D = $Solid/CollisionShape3D
@onready var mesh_instance: MeshInstance3D = $Solid/MeshInstance3D
@onready var trigger: Area3D = $TriggerZone

var _material: StandardMaterial3D
var _base_color: Color
var _timer := 0.0
var _state := "intact"


func _ready() -> void:
	# Always duplicate: the override material in the .tscn is shared across
	# every instance of this scene, and each crumbling platform needs its own
	# color to animate independently.
	var base_material := mesh_instance.get_surface_override_material(0)
	if base_material == null:
		base_material = mesh_instance.mesh.surface_get_material(0)
	_material = base_material.duplicate()
	mesh_instance.set_surface_override_material(0, _material)
	_base_color = _material.albedo_color
	var player := get_tree().get_first_node_in_group("player")
	if player and player.has_signal("respawned"):
		player.respawned.connect(_reset)


func _on_body_entered(body: Node3D) -> void:
	if _state == "intact" and body.is_in_group("player"):
		_state = "warning"
		_timer = 0.0


func _process(delta: float) -> void:
	if _state != "warning":
		return
	_timer += delta
	_material.albedo_color = _base_color.lerp(warning_color, _timer / warning_duration)
	if _timer >= warning_duration:
		_break()


func _break() -> void:
	_state = "broken"
	collision_shape.disabled = true
	solid.visible = false


func _reset() -> void:
	_state = "intact"
	_timer = 0.0
	_material.albedo_color = _base_color
	collision_shape.disabled = false
	solid.visible = true
