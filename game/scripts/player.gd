extends CharacterBody3D

signal respawned

@export var speed := 6.0
@export var jump_velocity := 9.0
@export var gravity := 20.0
@export var glide_fall_speed := 2.0
@export var max_jumps := 2
@export var fall_respawn_y := -20.0
@export var wind_ramp_speed := 20.0
@export var slippery_acceleration := 20.0
@export var slippery_turn_acceleration := 60.0
@export var air_acceleration := 20.0
@export var air_drag := 4.0

const MOUSE_SENSITIVITY := 0.003
const PITCH_MIN := deg_to_rad(-60.0)
const PITCH_MAX := deg_to_rad(10.0)

@onready var camera_pivot: Node3D = $CameraPivot
@onready var spring_arm: SpringArm3D = $CameraPivot/SpringArm3D

var jumps_remaining := 0
var was_on_floor := true
var last_checkpoint_position: Vector3
var wind_force := Vector3.ZERO
var target_wind_force := Vector3.ZERO
var traction := 1.0


func _ready() -> void:
	add_to_group("player")
	LevelState.register_player(self)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	jumps_remaining = max_jumps
	last_checkpoint_position = global_position


func set_checkpoint(checkpoint_position: Vector3) -> void:
	last_checkpoint_position = checkpoint_position


func respawn() -> void:
	global_position = last_checkpoint_position
	velocity = Vector3.ZERO
	jumps_remaining = max_jumps
	respawned.emit()


func set_wind_force(force: Vector3) -> void:
	target_wind_force = force


func set_traction(value: float) -> void:
	traction = value


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		camera_pivot.rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		spring_arm.rotation.x = clamp(
			spring_arm.rotation.x - event.relative.y * MOUSE_SENSITIVITY,
			PITCH_MIN,
			PITCH_MAX
		)
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = (
			Input.MOUSE_MODE_VISIBLE
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED
			else Input.MOUSE_MODE_CAPTURED
		)


func _physics_process(delta: float) -> void:
	if global_position.y < fall_respawn_y:
		respawn()
		return

	var on_floor := is_on_floor()
	if on_floor:
		jumps_remaining = max_jumps
	else:
		velocity.y -= gravity * delta
		if was_on_floor:
			# Walked off a ledge without jumping - that counts as having used the
			# ground jump already, so only the single midair jump remains.
			jumps_remaining = min(jumps_remaining, max_jumps - 1)
	was_on_floor = on_floor

	var is_gliding := (
		not on_floor
		and velocity.y < 0.0
		and Input.is_action_pressed("glide")
	)
	if is_gliding:
		velocity.y = max(velocity.y, -glide_fall_speed)

	if Input.is_action_just_pressed("jump") and jumps_remaining > 0:
		velocity.y = jump_velocity
		jumps_remaining -= 1

	wind_force = wind_force.move_toward(target_wind_force, wind_ramp_speed * delta)

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var forward := -camera_pivot.global_transform.basis.z
	var right := camera_pivot.global_transform.basis.x
	var move_dir := right * input_dir.x - forward * input_dir.y
	move_dir.y = 0.0
	if move_dir.length() > 0.0:
		move_dir = move_dir.normalized()

	var target_velocity_x := move_dir.x * speed + wind_force.x
	var target_velocity_z := move_dir.z * speed + wind_force.z

	if not on_floor:
		# Airborne: momentum carries, but isn't permanent. Input gradually steers
		# it; with no input, it slowly bleeds off toward zero instead of either
		# snapping to zero or lasting forever.
		if move_dir.length() > 0.0:
			velocity.x = move_toward(velocity.x, target_velocity_x, air_acceleration * delta)
			velocity.z = move_toward(velocity.z, target_velocity_z, air_acceleration * delta)
		else:
			velocity.x = move_toward(velocity.x, wind_force.x, air_drag * delta)
			velocity.z = move_toward(velocity.z, wind_force.z, air_drag * delta)
	elif traction >= 1.0:
		velocity.x = target_velocity_x
		velocity.z = target_velocity_z
	else:
		# traction scales the catch-up rate, so a lower value (set by a slippery
		# zone) means a longer slide - traction 1.0 always bypasses this entirely.
		# Actively steering uses a faster rate than coasting to a stop, since
		# reversing direction covers twice the speed range a stop does.
		var base_rate := slippery_turn_acceleration if move_dir.length() > 0.0 else slippery_acceleration
		var catch_up_rate := base_rate * traction
		velocity.x = move_toward(velocity.x, target_velocity_x, catch_up_rate * delta)
		velocity.z = move_toward(velocity.z, target_velocity_z, catch_up_rate * delta)

	move_and_slide()
