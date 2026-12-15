extends StaticBody3D

func getInteractMessage() -> String:
	return "(E) Read poem"
	
func onInteract():
	var poemDict = {
		"Text": get_parent().poem,
		"ButtonOne": "(G) Good poem"
	}
	return poemDict
