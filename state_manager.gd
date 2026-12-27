extends Node3D

@export var sarcophagus : Node3D

var state = {
	"adumbrations" : 0,
	"poem_evals": {
		
	}
}

signal state_changed

func _on_pillar_interacted() -> void:
	state.adumbrations += 1
	print("Adumbrations: " + str(state.adumbrations))
	_dispatch()

func getAdumbrationNumber() -> int:
	return state.adumbrations
	
func setPoemState(number, eval):
	state.poem_evals["number"] = eval
	_dispatch()
	
func _dispatch():
	state_changed.emit(state)
