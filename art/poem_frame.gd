@tool
extends Node3D

@export_multiline var poem : String : set = set_poem
signal evaluated

func set_poem(value):
	poem = value
	var lines = value.split("\n")
	var short_poem = ""
	print(lines.size())
	for n in min(11, lines.size()):
		short_poem += (lines[n] + "\n")
		
	short_poem += "(continued)"
	$Label3D.text = short_poem
