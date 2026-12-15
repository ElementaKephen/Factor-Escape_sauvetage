extends Area3D

@export var animation_player: AnimationPlayer
@export var nom_animation: String = "pushed"
@export var audio_player: AudioStreamPlayer3D

var pressed: bool = false

func _ready() -> void:
	# Détection automatique de l'AnimationPlayer frère s'il n'est pas assigné à la main
	if not animation_player:
		animation_player = get_parent().get_node_or_null("AnimationPlayer")

	area_entered.connect(_on_entered)
	area_exited.connect(_on_exited)
	body_entered.connect(_on_entered)
	body_exited.connect(_on_exited)

func _on_entered(_item: Node3D) -> void:
	if not pressed:
		pressed = true
		
		# 1. Lance l'animation de la pédale
		if animation_player and animation_player.has_animation(nom_animation):
			animation_player.play(nom_animation)
			
		# 2. Lance le son associé (Son1, Son2, etc.)
		if audio_player:
			audio_player.play()

func _on_exited(_item: Node3D) -> void:
	if pressed:
		pressed = false
		# Optionnel : joue l'animation à l'envers quand on relâche le bouton
		if animation_player and animation_player.has_animation(nom_animation):
			animation_player.play_backwards(nom_animation)
