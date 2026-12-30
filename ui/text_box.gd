extends Control

var close_action : String
@export var message_box : Control

var buttons = []
var callBacks = {
	
}

func _ready() -> void:
	buttons = [$Button1, $Button2, $Button3]
	for button in buttons:
		button.visible = false

func _process(_delta: float) -> void:
	if !visible:
		return

	if Input.is_action_just_released(close_action): # Do not trigger other actions
		callBacks = {}
		visible = false
		
	for action in callBacks:
		if Input.is_action_just_pressed(action):
			var activeIndex = callBacks[action].call()
			setActiveButton(activeIndex)

func setCloseAction(actionName : String):
	close_action = actionName
	
func setCallbacks(value):
	callBacks = value
	
func _setCallback(actionName, callback: Callable):
	callBacks[actionName] = callback

func setBoxText(text):
	#$Label.text = text
	#$Label.visible = true
	$RichTextLabel.text = text
	$RichTextLabel.visible = true
	visible = true
	message_box.visible = false
		
func setButtonOneText(text):
	$Button1.text = text
	$Button1.visible = text != ""
	
func setButtonTwoText(text):
	$Button2.text = text
	$Button2.visible = text != ""

func setButtonThreeText(text):
	$Button3.text = text
	$Button3.visible = text != ""
	
func setActiveButton(button_index : int):
	for n in 3:
		buttons[n].button_pressed = (n == button_index)
	
#func _process(delta):
	#if Input.is_action_pressed("ui_down"):
		#get_v_scroll().value += 1
	#elif Input.is_action_pressed("ui_up"):
		#get_v_scroll().value -= 1
