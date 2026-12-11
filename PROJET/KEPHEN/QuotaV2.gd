extends StaticBody3D
@onready var counter_text = get_node("LabelCounter")
@onready var conveyor_start = get_node("ConveyorStart")
@onready var produit = get_node("Ball1")
@onready var spawn = get_node("Pickable Spawnpoint")
var counter = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	counter_text.text = str(counter)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
		counter+=1
		if counter >= 10 :
			counter = 0
			counter_text.text = str(counter)
		else :
			counter_text.text = str(counter)


func _on_area_3d_body_exited(body: Node3D) -> void:
	body.set_constant_force(Vector3(0,0,0))
