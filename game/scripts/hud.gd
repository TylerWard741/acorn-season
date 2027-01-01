extends Control

@onready var acorn_label: Label = $AcornLabel
@onready var status_label: Label = $StatusLabel


func _ready() -> void:
	LevelState.acorn_collected.connect(_on_acorn_collected)
	LevelState.level_completed.connect(_on_level_completed)
	status_label.visible = false
	_on_acorn_collected(LevelState.acorn_count, LevelState.quota)


func _on_acorn_collected(count: int, quota: int) -> void:
	acorn_label.text = "Acorns: %d / %d" % [count, quota]


func _on_level_completed(success: bool) -> void:
	status_label.visible = true
	status_label.text = "Level Complete!" if success else "Need more acorns before the exit opens."
