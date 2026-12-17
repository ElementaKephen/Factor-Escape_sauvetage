extends Node3D

@onready var Pipe_Sound_Win: AudioStreamPlayer3D = $Pipe_Sound_Win

var tuyaux_places: Array[StringName] = [
	&"", &"", &"", &""
]

var combinaison_correcte: Array[Variant] = [
	&"Tuyau_I",
	&"Tuyau_L",
	&"Tuyau_X",
	&"Tuyau_I2"
]

func _on_snap_zone_1_has_picked_up(what: Variant) -> void:
	ajouter_tuyau(0, what)

func _on_snap_zone_2_has_picked_up(what: Variant) -> void:
	ajouter_tuyau(1, what)

func _on_snap_zone_3_has_picked_up(what: Variant) -> void:
	ajouter_tuyau(2, what)

func _on_snap_zone_4_has_picked_up(what: Variant) -> void:
	ajouter_tuyau(3, what)

func _on_snap_zone_1_on_dropped() -> void:
	retirer_tuyau(0)

func _on_snap_zone_2_on_dropped() -> void:
	retirer_tuyau(1)

func _on_snap_zone_3_on_dropped() -> void:
	retirer_tuyau(2)

func _on_snap_zone_4_on_dropped() -> void:
	retirer_tuyau(3)

func ajouter_tuyau(index: int, nom_tuyau: Variant) -> void:

	tuyaux_places[index] = nom_tuyau.name
	print(tuyaux_places)
	
	verifier_combinaison()

func retirer_tuyau(index: int) -> void:
	tuyaux_places[index] = ""
	print(tuyaux_places)
	verifier_combinaison()

func verifier_combinaison() -> void:

	if tuyaux_places.has(""):
		return
	if tuyaux_places == combinaison_correcte:
		Pipe_Sound_Win.play()
	else:
		print("CHEMIN INCORRECT !")
