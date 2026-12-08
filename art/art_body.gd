@tool
extends StaticBody3D

func getInteractMessage() -> String:
	return get_parent().message
