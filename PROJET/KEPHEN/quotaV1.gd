extends StaticBody3D
@onready var counter_text = get_node("LabelCounter")
var counter = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	counter_text.text = counter
	var button = get_node("PushButton1")
	button.button_pressed.connnect(_pressed_the_button)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed_the_button():
	counter+=1
	if counter <= 10 :
		counter = 0
		counter_text.text = counter
	else :
		counter_text.text = counter
	
		
