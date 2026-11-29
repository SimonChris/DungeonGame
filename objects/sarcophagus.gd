@tool
extends Node3D

@export var closed : bool = true : set = set_closed, get = get_closed

func set_closed(value):
	closed = value
	$lid.set_closed(value)
	
func get_closed():
	return closed
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_closed(closed)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
