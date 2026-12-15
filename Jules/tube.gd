extends Node3D
@export var animationtrade: AnimationPlayer
@export var animationspawn: AnimationPlayer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	print("360 noscope incoming")
	animationspawn.play("capsule trade")
	pass # Replace with function body.
