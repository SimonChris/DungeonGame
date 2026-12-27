@tool
extends Node3D

@export_multiline var poem : String : set = set_poem
@export var number : int
@export var StateManager : Node3D
signal evaluated

enum EVALS { NONE, GOOD, BAD }

var eval : EVALS = EVALS.NONE

func _ready() -> void:
	StateManager.state_changed.connect(on_state_changed)

func on_state_changed(state):
	pass

func set_poem(value):
	poem = value
	var lines = value.split("\n")
	var short_poem = ""
	print(lines.size())
	for n in min(11, lines.size()):
		short_poem += (lines[n] + "\n")
		
	short_poem += "(continued)"
	$Label3D.text = short_poem
