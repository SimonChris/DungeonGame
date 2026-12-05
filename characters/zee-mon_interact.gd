extends StaticBody3D

var interacted : bool = false
var message : String = "(E) Awaken"

func getInteractMessage() -> String:
	return message

func onInteract() -> void:
	if(interacted):
		return
		
	interacted = true
	#$AudioStreamPlayer3D.play()
	message = "To awaken the sleeper, adjudicate the poetry!"
