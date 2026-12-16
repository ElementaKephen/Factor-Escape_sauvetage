extends Node3D

const GRP_MAIN := "Groupe_Main"
 
const MELODIE_SECRETE: Array[int] = [0, 3, 2, 0]
var MELODIE_EN_COURS: Array[int] = []


func _on_zone_entree(PedaleNumber) -> void:
	MELODIE_EN_COURS += [PedaleNumber]
	print(MELODIE_EN_COURS)
	if MELODIE_EN_COURS.size() == 4:
		if MELODIE_EN_COURS == MELODIE_SECRETE:
			print("win")
		else:
			MELODIE_EN_COURS = []
