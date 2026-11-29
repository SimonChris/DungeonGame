@tool
extends MeshInstance3D

func set_closed(value):
	visible = value
	get_child(0).get_child(0).disabled = !value

#func open():
	#visible = false
	#get_child(0).get_child(0).disabled = true
#
#func close():
	#visible = true
	#get_child(0).get_child(0).disabled = false
