extends Area3D

@export var animation_player: AnimationPlayer
@export var nom_animation: String = "pushed"
@export var audio_player: AudioStreamPlayer3D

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
			elif self.name == "Area3D_02":
				PedaleNumber = 1
			elif self.name == "Area3D_03":
				PedaleNumber = 2
			elif self.name == "Area3D_04":
				PedaleNumber = 3
			# Lance l'animation de la pédale
			animation_player.play("pushed")
				
			# Lance le son associé
			if audio_player:
				audio_player.play()
			pedale_pressee.emit(PedaleNumber)
	else:
		pressed = false
