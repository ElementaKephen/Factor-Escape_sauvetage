extends Node3D

var Capsulescene = preload("res://capsule.tscn")
var Tuyau_X = preload("res://ALEXIS/Scenes/Tuyaux/tuyau_x.tscn")
var Tuyau_I = preload("res://ALEXIS/Scenes/Tuyaux/tuyau_I.tscn")
var Tuyau_l = preload("res://ALEXIS/Scenes/Tuyaux/tuyau_l.tscn")
var Tuyau_I2 = preload("res://ALEXIS/Scenes/Tuyaux/tuyau_I.tscn")

@onready var cap_spawnpoint: Marker3D = $Cap_Spawnpoint
@onready var pipe_spawnpoint: Marker3D = $Pipe_Spawnpoint

var win_count = 0

func _on_enigme_win() -> void:
	win_count = win_count + 1
	print(win_count)
	if win_count == 1:
		var Tuyau_X = Tuyau_X.instantiate()
		add_child(Tuyau_X)
		Tuyau_X.global_position = pipe_spawnpoint.global_position
		await get_tree().create_timer(2).timeout
		var Tuyau_I = Tuyau_I.instantiate()
		add_child(Tuyau_I)
		Tuyau_I.global_position = pipe_spawnpoint.global_position
	elif win_count == 2:
		var Tuyau_I2 = Tuyau_I2.instantiate()
		add_child(Tuyau_I2)
		Tuyau_I2.global_position = pipe_spawnpoint.global_position
		await get_tree().create_timer(2).timeout
		var Tuyau_l = Tuyau_l.instantiate()
		add_child(Tuyau_l)
		Tuyau_l.global_position = pipe_spawnpoint.global_position
	var capsule = Capsulescene.instantiate()
	add_child(capsule)
	capsule.global_position = cap_spawnpoint.global_position
