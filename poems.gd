extends Node3D

@export var StateManager : Node3D

func _ready() -> void:
	StateManager.state_changed.connect(on_state_changed)
	$PoemFrame.evaluated.connect(_on_poem_evaluated)
	$PoemFrame2.evaluated.connect(_on_poem_evaluated)

func on_state_changed(state):
	for poem in get_children():
		poem.on_state_changed(state.poem_evals)
		
func _on_poem_evaluated(number: int, eval):
	StateManager.setPoemState(number, eval)
