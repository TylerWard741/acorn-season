extends Node
## Defines the project's input actions in code instead of project.godot's
## serialized resource syntax, so the input map stays plain-text and
## reviewable like the rest of the project.

func _ready() -> void:
	_bind_key_and_button("move_forward", KEY_W, JOY_BUTTON_INVALID)
	_bind_key_and_button("move_back", KEY_S, JOY_BUTTON_INVALID)
	_bind_key_and_button("move_left", KEY_A, JOY_BUTTON_INVALID)
	_bind_key_and_button("move_right", KEY_D, JOY_BUTTON_INVALID)
	_bind_key_and_button("jump", KEY_SPACE, JOY_BUTTON_A)
	_bind_key_and_button("glide", KEY_SHIFT, JOY_BUTTON_X)

	_bind_axis("move_forward", JOY_AXIS_LEFT_Y, -1.0)
	_bind_axis("move_back", JOY_AXIS_LEFT_Y, 1.0)
	_bind_axis("move_left", JOY_AXIS_LEFT_X, -1.0)
	_bind_axis("move_right", JOY_AXIS_LEFT_X, 1.0)


func _bind_key_and_button(action: String, key: Key, joy_button: JoyButton) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)

	var key_event := InputEventKey.new()
	key_event.physical_keycode = key
	InputMap.action_add_event(action, key_event)

	if joy_button != JOY_BUTTON_INVALID:
		var joy_event := InputEventJoypadButton.new()
		joy_event.button_index = joy_button
		InputMap.action_add_event(action, joy_event)


func _bind_axis(action: String, axis: JoyAxis, axis_value: float) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)

	var axis_event := InputEventJoypadMotion.new()
	axis_event.axis = axis
	axis_event.axis_value = axis_value
	InputMap.action_add_event(action, axis_event)
