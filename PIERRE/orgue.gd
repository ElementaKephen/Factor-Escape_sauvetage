extends Node3D

const GROUPE_MAIN := "main_joueur"
var MELODIESECRET: Array[int] = [0,3,2,0,0]
var MELODIE_EN_COURS: Array[int] = []
var CurrentCodeSize: int = 0

@onready var cubes: Array[Area3D] = [
	get_node("Cube1"), get_node("Cube2"), get_node("Cube3"), get_node("Cube4")
]

#  Attribution des cubes dans la liste pour func _on_cube_touche
func _ready() -> void:
	for i in cubes.size():
		cubes[i].area_entered.connect(_on_cube_touche.bind(i))

func _on_cube_touche(autre: Node3D, i):
	if not autre.is_in_group(GROUPE_MAIN):
		return
	if i == 0:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$Son1.play()
		print(MELODIE_EN_COURS)
	elif i == 1:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$Son2.play()
		print(MELODIE_EN_COURS)
	elif i == 2:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$Son3.play()
		print(MELODIE_EN_COURS)
	elif i == 3:
		MELODIE_EN_COURS += [i]
		CurrentCodeSize += 1
		$Son4.play()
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


	
	
	
	
