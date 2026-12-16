extends Node3D

const GRP_MAIN := "Groupe_Main"
# 0 2 3 
const MELODIE_SECRETE: Array[int] = [0, 2, 3, 1, 0, 2, 0, 2, 3, 2, 2, 2]
var MELODIE_EN_COURS: Array[int] = []

@onready var buzzer: AudioStreamPlayer3D = $Buzzzer
signal Orgue_win

func _on_zone_entree(PedaleNumber) -> void:
	MELODIE_EN_COURS += [PedaleNumber]
	print(MELODIE_EN_COURS)
	if MELODIE_EN_COURS.size() == 12:
		if MELODIE_EN_COURS == MELODIE_SECRETE:
			Orgue_win.emit()
			print("win")
		else:
			MELODIE_EN_COURS = []
			await get_tree().create_timer(1.5).timeout
			buzzer.play()
