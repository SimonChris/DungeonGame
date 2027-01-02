@tool
extends Node3D

@export_multiline var poem : String : set = set_poem
@export var number : int
signal evaluated

enum EVALS { GOOD, BAD, NONE }

var eval : EVALS = EVALS.NONE

func on_state_changed(state):
	print(state)
	if state.has(number):
		eval = state[number]

func set_poem(value):
	poem = value
	var lines = value.split("\n")
	var short_poem = ""
	for n in min(11, lines.size()):
		short_poem += (lines[n] + "\n")
		
	short_poem += "(continued)"
	$Label3D.text = short_poem

func on_poem_eval_changed(eval : EVALS):
	evaluated.emit(number, eval)
