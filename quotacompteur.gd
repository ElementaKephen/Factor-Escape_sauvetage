extends Node
@onready var text = get_node("LabelCounter")
var counter = 0
var timer_started = false
var has_done_quota = false
var maximum = 10
@onready var timer= get_node("Timer")
@onready var worktimer = get_node("Timer2")
@onready var work_success: AudioStreamPlayer3D = $"../work_success"
@onready var Back_to_work: AudioStreamPlayer3D = $"../Back_to_work"
signal pause
signal travail
var red = Color(1.0,0.0,0.0,1.0)
var white = Color(1.0,1.0,1.0,1.0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.counter.text = str(counter)
	worktimer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer_started == true :
		if (int(timer.time_left)/60) < 10 :
			text.minutes.text = "0"+ str(int(timer.time_left) / 60)
		else :
			text.minutes.text = str(int(timer.time_left) / 60)
		if (int(timer.time_left)%60) < 10 :
			text.seconds.text = "0"+ str(int(timer.time_left) % 60)
		else :
			text.seconds.text = str(int(timer.time_left) % 60)

func counter_plus():
	counter+=1
	if counter >= maximum :
		counter = 0
		text.counter.text = str(counter)
		has_done_quota = true
		text_to_white()
		_timer_launch()
		work_success.play()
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
	has_done_quota = false
	travail.emit()
	worktimer.start()
	Back_to_work.play()

func text_to_white():
		text.minutes.set_modulate(white)
		text.seconds.set_modulate(white)
		text.counter.set_modulate(white)
		text.max_counter.set_modulate(white)
		text.operator.set_modulate(white)
		
func text_to_red():
		text.minutes.set_modulate(red)
		text.seconds.set_modulate(red)
		text.counter.set_modulate(red)
		text.max_counter.set_modulate(red)
		text.operator.set_modulate(red)
	
func _on_worktimer_timeout() -> void:
	if not has_done_quota :
		text_to_red()
		worktimer.start()
