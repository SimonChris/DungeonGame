extends Node3D

@export var state_manager : Node3D

func onInteract():
	$AnimationPlayer.play("emote-yes")
	
func onInteractTwo():
	$AnimationPlayer.play("die")
	$AudioStreamPlayer3D.play()
	
func getAdumbrationNumber():
	return state_manager.getAdumbrationNumber()
