extends Node3D

@export var StateManager : Node3D

func _ready() -> void:
	StateManager.state_changed.connect(on_state_changed)

func on_state_changed(state):
	for poem in get_children():
		poem.on_state_changed(state)
