extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Area3D.body_entered.connect(_on_entered)
	pass # Replace with function body.

func _on_entered(body: Node3D):
	if body.name != "player":
		return
	
	$AudioStreamPlayer3D.play()
