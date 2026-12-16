extends Node3D

var Capsulescene = preload("res://capsule.tscn")
@onready var spawnpoint: Marker3D = $Capsule_Spawn/Spawnpoint


func _on_enigme_win() -> void:
	var capsule = Capsulescene.instantiate()
	add_child(capsule)
	capsule.global_position = spawnpoint.global_position
