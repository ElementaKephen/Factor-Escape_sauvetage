extends Node
@onready var text = get_node("LabelCounter")
var counter = 0
var timer_started = false
@onready var timer= get_node("Timer")
signal pause
signal travail

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	counter = 0
	text.counter.text = str(counter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer_started == true :
		text.minutes.text = str(int(timer.time_left) / 60)
		text.seconds.text = str(int(timer.time_left) % 60)

func counter_plus():
	counter+=1
	if counter >= 10 :
		counter = 0
		text.counter.text = str(counter)
		_timer_launch()
	else :
		text.counter.text = str(counter)

func _timer_launch():
	text.minutes.show()
	text.seconds.show()
	text.counter.hide()
	text.max_counter.hide()
	text.operator.text = ":"
	timer.start()
	timer_started = true
	pause.emit()


func _on_timer_timeout() -> void:
	text.minutes.hide()
	text.seconds.hide()
	text.counter.show()
	text.max_counter.show()
	text.operator.text = "/"
	timer_started = false
	travail.emit()
	pass # Replace with function body.
