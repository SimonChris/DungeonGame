extends StaticBody3D

func getInteractMessage() -> String:
	return "(E) Read poem"
	
func onInteract():
	var poemDict = {
		"Text": get_parent().poem,
		"ButtonOne": "(G) Good poem",
		"ButtonTwo": "(B) Bad poem",
		"ButtonThree": "(Space) Close",
		"ButtonActive" : get_parent().eval,
		"CallBacks": {
			"good": func():
				print("Good")
				return 0,
			"bad": func():
				return 1,
		}
	}
	return poemDict
