extends Node3D

# --- Configuration de la mélodie ---
const MELODIE_SECRETE: Array[int] = [0, 3, 2, 0, 0]
var melodie_en_cours: Array[int] = []




var rotations_initiales: Array[Vector3] = []
var pedales_enfoncees: Array[bool] = [false, false, false, false]

func _ready() -> void:
	for i in range(4):
		rotations_initiales.append(Vector3.ZERO)
			
	# Anime en douceur chaque pédale selon si elle est touchée ou relâchée
func _on_zone_entree(autre: Node3D, index: int) -> void:
	print("Touché par : ", autre.name) # Affiche ce qui touche la pédale
	if pedales_enfoncees[index]:
		return

	pedales_enfoncees[index] = true
	# ... la suite de votre fonction ne change pas ...

	

		
	# 2. Enregistrer la note et vérifier la mélodie
	melodie_en_cours.append(index)
	print("Note jouée : ", index, " | Mélodie : ", melodie_en_cours)

	if melodie_en_cours.size() == MELODIE_SECRETE.size():
		if melodie_en_cours == MELODIE_SECRETE:
			print("SUCCÈS : Rococo !")
		else:
			print("ÉCHEC : pasrococo")
		melodie_en_cours.clear()

func _on_zone_sortie(autre: Node3D, index: int) -> void:
		pedales_enfoncees[index] = false
		
# Détecte automatiquement les mains VR sans avoir besoin de groupe
func _est_une_main_vr(node: Node) -> bool:
	var current = node
	while current:
		if current is XRController3D or "Hand" in current.name:
			return true
		current = current.get_parent()
	return false
