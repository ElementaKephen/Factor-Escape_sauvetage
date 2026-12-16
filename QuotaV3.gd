extends Node3D
@onready var counter = get_node("Quota")
@onready var produit = preload("res://ALEXIS/Scenes/Intégrations/brique.tscn")
@onready var spawn = get_node("Pickable Spawnpoint")
var instance
var spawnpoint
var is_en_pause = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = get_node("PushButton1/InteractableAreaButton")
	button.button_pressed.connect(_pressed_the_button)
	counter.travail.connect(_au_travail)
	counter.pause.connect(_en_pause)
	production()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if is_en_pause == false :
		if body.is_in_group("Produit"):
			production()
			body.queue_free()
			counter.counter_plus()

func _pressed_the_button(bouton):
	if is_en_pause == false :
		instance.queue_free()
		production()

func _au_travail():
	is_en_pause = false
	production()

func _en_pause():
	is_en_pause = true
	instance.queue_free()
	
func production():
	instance = produit.instantiate()
	add_child(instance)
	instance.set_position(spawn.get_position())
