extends Node3D

const GROUPE_MAIN := "main_joueur"
var MELODIE_SECRETE: Array[int] = [0, 3, 2, 0, 0]
var melodie_en_cours: Array[int] = []

@onready var pedals: Array[Area3D] = [
	$PedalPivot/Pedal1,
	$PedalPivot/Pedal2,
	$PedalPivot/Pedal3,
	$PedalPivot/Pedal4
]

@onready var sons: Array[AudioStreamPlayer3D] = [
	$Son1,
	$Son2,
	$Son3,
	$Son4
]

func _ready() -> void:
	for i in pedals.size():
		if pedals[i]:
			# Détecte aussi bien les Area3D que les corps physiques des mains VR
			pedals[i].area_entered.connect(_on_pedal_touche.bind(i))
			pedals[i].body_entered.connect(_on_pedal_touche.bind(i))

func _on_pedal_touche(autre: Node3D, index: int) -> void:
	# Vérifie si le nœud ou l'un de ses parents appartient au groupe de la main
	if not _est_une_main_joueur(autre):
		return

	# Ajoute la note et joue le son correspondant
	melodie_en_cours.append(index)
	if index < sons.size() and sons[index]:
		sons[index].play()
		
	print("Mélodie actuelle : ", melodie_en_cours)

	# Vérifie la séquence une fois 5 notes jouées
	if melodie_en_cours.size() == MELODIE_SECRETE.size():
		if melodie_en_cours == MELODIE_SECRETE:
			print("Rococo !")
		else:
			print("pasrococo")
		
		# Réinitialise pour le prochain essai
		melodie_en_cours.clear()
	else:
		print("Notes jouées : ", melodie_en_cours.size(), " / ", MELODIE_SECRETE.size())

# Remonte les parents pour trouver le groupe même si c'est un sous-objet de la main XR qui touche
func _est_une_main_joueur(node: Node) -> bool:
	var current = node
	while current:
		if current.is_in_group(GROUPE_MAIN):
			return true
		current = current.get_parent()
	return false
