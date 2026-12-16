extends Node3D
@export var animationtrade: AnimationPlayer
@export var animationspawn: AnimationPlayer
@export var pickable_object: XRToolsPickable
@export var collision_shape_3d: CollisionShape3D
@export var capsule: MeshInstance3D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	animationspawn.play("Spawning tuyau T")
	pass # Replace with function body.

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Capsule"):
		print("wazzah")
		animationtrade.play("capsule trade")
	pass # Replace with function body.
