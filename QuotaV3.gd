extends StaticBody3D
@onready var counter = get_node("Quota")
@onready var produit = get_node("Brique")
@onready var spawn = get_node("Pickable Spawnpoint")
@onready var blackbox = get_node("Blackbox")
var spawnpoint
var is_en_pause = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = get_node("PushButton1/InteractableAreaButton")
	produit.set_position(spawn.get_position())
	button.button_pressed.connect(_pressed_the_button)
	counter.travail.connect(_au_travail)
	counter.pause.connect(_en_pause)

func _on_area_3d_body_entered(body: Node3D) -> void:
	if is_en_pause == false :
		if body.is_in_group("Produit"):
			produit.set_position(spawn.get_position())
			counter.counter_plus()

func _pressed_the_button(bouton):
	if is_en_pause == false :
		produit.set_position(spawn.get_position())

func _au_travail():
	is_en_pause = false
	produit.show()
	produit.set_position(spawn.get_position())

func _en_pause():
	is_en_pause = true
	produit.hide()
	produit.set_position(blackbox.get_position())
