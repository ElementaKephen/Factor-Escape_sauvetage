extends Node3D

const GROUPE_MAIN := "main_joueur"
var MELODIESECRET: Array[int] = [0,3,2,0,0]
var MELODIE_EN_COURS: Array[int] = []
var CurrentCodeSize: int = 0

@onready var pédales: Array[Area3D] = [
	get_node("orgue_pédales/pedale_01/Area3D_01"), get_node("orgue_pédales/pedale_01/Area3D_02"), get_node("orgue_pédales/pedale_01/Area3D_03"), get_node("orgue_pédales/pedale_01/Area3D_04")
]

#  Attribution des pédales dans la liste pour func _on_cube_touche
func _ready() -> void:
	for i in pédales.size():
		pédales[i].area_entered.connect(_on_cube_touche.bind(i))

func _on_cube_touche(autre: Node3D, i):
	if not autre.is_in_group(GROUPE_MAIN):
		return
	if i == 0:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$"orgue_pédales/Sons/Son1".play()
		print(MELODIE_EN_COURS)
	elif i == 1:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$"orgue_pédales/Sons/Son2".play()
		print(MELODIE_EN_COURS)
	elif i == 2:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$"orgue_pédales/Sons/Son3".play()
		print(MELODIE_EN_COURS)
	elif i == 3:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$"orgue_pédales/Sons/Son4".play()
		print(MELODIE_EN_COURS)
		
	if CurrentCodeSize == 5:
		if MELODIE_EN_COURS == MELODIESECRET:
			print("Rococo")
			MELODIE_EN_COURS = []
			CurrentCodeSize = 0
		else:
			print("pasrococo")
			MELODIE_EN_COURS = []
			CurrentCodeSize = 0
	else: 
		print("test")
		print(CurrentCodeSize)


	
	
	
	
