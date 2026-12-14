extends Node3D

var tween

func _GearMoveNeedles():
	tween = create_tween()
	tween.tween_property($Aiguille, "rotation_degrees", 45, 1)
