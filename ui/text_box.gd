extends Control

var close_action : String
@export var message_box : Control

func _ready() -> void:
	$Button1.visible = false
	$Button2.visible = false
	$Button3.visible = false

func _process(_delta: float) -> void:
	if !visible:
		return

	if Input.is_action_just_released(close_action): # Do not trigger other actions
		visible = false

func setCloseAction(actionName : String):
	close_action = actionName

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
	
#func _process(delta):
	#if Input.is_action_pressed("ui_down"):
		#get_v_scroll().value += 1
	#elif Input.is_action_pressed("ui_up"):
		#get_v_scroll().value -= 1
