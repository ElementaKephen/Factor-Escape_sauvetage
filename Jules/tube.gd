extends Node3D
@export var animationtrade: AnimationPlayer
@export var animationspawn: AnimationPlayer
@export var pickable_object: XRToolsPickable
@export var collision_shape_3d: CollisionShape3D
@export var capsule: MeshInstance3D


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	animationspawn.play("Spawning tuyau T")

func _on_area_3d_body_entered(body: Node3D) -> void:
	print("triggred:", body)
	if body.is_in_group("Capsule"):
		print("wazzah")
		animationtrade.play("capsule trade")
