extends StaticBody3D
@onready var produit = get_node("PickableObject")
@onready var spawn = get_node("Pickable Spawnpoint")
var counter = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = get_node("PushButton1/InteractableAreaButton")
	button.button_pressed.connect(_pressed_the_button)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed_the_button(bouton):
	produit.set_position(spawn.get_position())
	
		
