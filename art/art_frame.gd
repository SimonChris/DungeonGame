@tool
extends Node3D

@export var message = ""
@export var painting : Texture2D : set = set_painting

func set_painting(value):
	painting = value
	var material = StandardMaterial3D.new()
	#var texture = load("res://assets/sprites/project_icon.png") as CompressedTexture2D
	material.albedo_texture = painting
	$CanvasMesh.set_surface_override_material(0, material)

#func _ready() -> void:
