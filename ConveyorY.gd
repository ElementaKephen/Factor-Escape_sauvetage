extends StaticBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Calle$"../StaticBody3D/Pickable Spawnpoint"d every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3_dy_body_entered(body: Node3D) -> void:
	print("rococo")
	body.set_constant_force(Vector3(0,0,45))


func _on_area_3_dy_body_exited(body: Node3D) -> void:
	body.set_constant_force(Vector3(0,0,0))
