extends Node3D
@onready var minutes = get_node("Minutes")
@onready var counter = get_node("Counter")
@onready var operator = get_node("Middle")
@onready var seconds = get_node("Seconds")
@onready var max_counter = get_node("Max_Counter")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
