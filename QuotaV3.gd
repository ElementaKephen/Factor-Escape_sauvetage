extends StaticBody3D
@onready var counter = get_node("Quota")
@onready var conveyor_start = get_node("ConveyorStart")
@onready var produit = get_node("PickableObject")
@onready var spawn = get_node("Pickable Spawnpoint")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = get_node("PushButton1/InteractableAreaButton")
	produit.set_position(spawn.get_position())
	button.button_pressed.connect(_pressed_the_button)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	counter._counter_plus()
	produit.set_position(spawn.get_position())

func _pressed_the_button(bouton):
	produit.set_position(spawn.get_position())
