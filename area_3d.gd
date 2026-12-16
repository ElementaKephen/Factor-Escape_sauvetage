extends Area3D

@export var animation_player: AnimationPlayer
@export var nom_animation: String = "pushed"

@onready var son_1: AudioStreamPlayer3D = $Son1
@onready var son_2: AudioStreamPlayer3D = $Son2
@onready var son_3: AudioStreamPlayer3D = $Son3
@onready var son_4: AudioStreamPlayer3D = $Son4

var pressed: bool = false
var PedaleNumber: int = -1
signal pedale_pressee

func _ready() -> void:
	# Détection automatique de l'AnimationPlayer frère s'il n'est pas assigné à la main
	if not animation_player:
		animation_player = get_parent().get_node_or_null("AnimationPlayer")

	area_entered.connect(_on_entered)
	body_entered.connect(_on_entered)

func _on_entered(_item: Node3D) -> void:
	if not pressed:
		pressed = true
		if animation_player.is_playing() == false:
			if self.name == "Area3D_01":
				PedaleNumber = 0
				son_1.play()
			elif self.name == "Area3D_02":
				PedaleNumber = 1
				son_2.play()
			elif self.name == "Area3D_03":
				PedaleNumber = 2
				son_3.play()
			elif self.name == "Area3D_04":
				PedaleNumber = 3
				son_4.play()
			# Lance l'animation de la pédale
			animation_player.play("pushed")
			
			pedale_pressee.emit(PedaleNumber)
	else:
		pressed = false
