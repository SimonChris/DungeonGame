@tool
extends Node3D

@export var closed : bool = true : set = set_closed, get = get_closed
@export var StateManager : Node3D

func set_closed(value):
	closed = value
	$lid.set_closed(value)
	
func get_closed():
	return closed
	
func _ready() -> void:
	set_closed(closed)
	StateManager.state_changed.connect(on_state_changed)
	
func on_state_changed(state):
	if(state.adumbrations == 4):
		closed = false
		print("2.0: All pillars adumbrated!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
