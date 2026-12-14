extends Node
@onready var text_left = get_node("LabelCounter")
var counter = 0
var timer_minutes = 2
var timer_secondes = 30

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	counter = 0
	text_left.text = str(counter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _counter_plus():
	counter+=1
	if counter >= 10 :
		counter = 0
		counter_text.text = str(counter)
	else :
		counter_text.text = str(counter)

func _timer_lanuch()
