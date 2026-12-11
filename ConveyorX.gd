extends StaticBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3_dx_body_entered(body: Node3D) -> void:
	print("rococo")
	body.set_constant_force(Vector3(45,0,0))

func _on_area_3_dx_body_exited(body: Node3D) -> void:
	body.set_constant_force(Vector3(0,0,0))
