extends Node3D

@export var acorn_quota: int = 5


func _ready() -> void:
	LevelState.reset(acorn_quota)
