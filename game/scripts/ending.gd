extends Node3D

@export var credits_delay := 4.0
@export var acorn_pile_radius := 0.6

@onready var acorn_pile: Node3D = $AcornPile
@onready var ending_control: Control = $CanvasLayer/EndingControl
@onready var credits_control: Control = $CanvasLayer/CreditsControl
@onready var acorn_count_label: Label = $CanvasLayer/EndingControl/CenterContainer/VBoxContainer/AcornCountLabel
@onready var credits_acorn_label: Label = $CanvasLayer/CreditsControl/CenterContainer/VBoxContainer/CreditsAcornLabel
@onready var credits_timer: Timer = $CreditsTimer
@onready var camera: Camera3D = $Camera3D


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	camera.look_at(Vector3(0, 0.8, 0), Vector3.UP)

	var acorn_text := "%d acorns stored for winter." % LevelState.acorn_count
	acorn_count_label.text = acorn_text
	credits_acorn_label.text = "Final count: %d acorns" % LevelState.acorn_count

	_spawn_acorn_pile(LevelState.acorn_count)

	ending_control.visible = true
	credits_control.visible = false
	credits_timer.wait_time = credits_delay
	credits_timer.timeout.connect(_show_credits)
	credits_timer.start()


func _spawn_acorn_pile(count: int) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = 0.22
	mesh.height = 0.44
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.45, 0.28, 0.12)
	mesh.material = material

	for i in range(count):
		var acorn := MeshInstance3D.new()
		acorn.mesh = mesh
		var angle := randf() * TAU
		var radius := randf() * acorn_pile_radius
		acorn.position = Vector3(cos(angle) * radius, 0.22, sin(angle) * radius)
		acorn_pile.add_child(acorn)


func _show_credits() -> void:
	ending_control.visible = false
	credits_control.visible = true
