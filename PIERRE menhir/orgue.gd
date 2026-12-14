extends Node3D

# --- Configuration de la mélodie ---
const MELODIE_SECRETE: Array[int] = [0, 3, 2, 0, 0]
var melodie_en_cours: Array[int] = []

# --- Configuration de l'animation ---
@export var max_angle_deg: float = 20.0 # Angle quand la pédale est enfoncée
@export var rotation_axis: Vector3 = Vector3.RIGHT # Axe de rotation (X)
@export var smooth_speed: float = 15.0

# --- Références à glisser-déposer dans l'inspecteur (plus d'erreur de chemin !) ---
@export var pivots_pedales: Array[Node3D] # Glissez vos 4 pivots ici
@export var zones_detection: Array[Area3D] # Glissez vos 4 Area3D ici
@export var sons: Array[Node] # Glissez Son1, Son2, Son3, Son4 ici

var rotations_initiales: Array[Vector3] = []
var pedales_enfoncees: Array[bool] = [false, false, false, false]

func _ready() -> void:
	for i in pivots_pedales.size():
		if pivots_pedales[i]:
			rotations_initiales.append(pivots_pedales[i].rotation_degrees)
		else:
			rotations_initiales.append(Vector3.ZERO)
			
	for i in zones_detection.size():
		if zones_detection[i]:
			zones_detection[i].area_entered.connect(_on_zone_entree.bind(i))
			zones_detection[i].body_entered.connect(_on_zone_entree.bind(i))
			zones_detection[i].area_exited.connect(_on_zone_sortie.bind(i))
			zones_detection[i].body_exited.connect(_on_zone_sortie.bind(i))

func _process(delta: float) -> void:
	# Anime en douceur chaque pédale selon si elle est touchée ou relâchée
	for i in pivots_pedales.size():
		if pivots_pedales[i]:
			var angle = max_angle_deg if pedales_enfoncees[i] else 0.0
			var cible = rotations_initiales[i] + (rotation_axis * angle)
			pivots_pedales[i].rotation_degrees = pivots_pedales[i].rotation_degrees.lerp(cible, delta * smooth_speed)

func _on_zone_entree(autre: Node3D, index: int) -> void:
	if not _est_une_main_vr(autre):
		return
	
	# Évite de rejouer le son en boucle tant que la main reste dedans
	if pedales_enfoncees[index]:
		return

	pedales_enfoncees[index] = true
	
	# 1. Jouer le son
	if index < sons.size() and sons[index]:
		sons[index].play()
		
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
	if _est_une_main_vr(autre):
		pedales_enfoncees[index] = false

# Détecte automatiquement les mains VR sans avoir besoin de groupe
func _est_une_main_vr(node: Node) -> bool:
	var current = node
	while current:
		if current is XRController3D or "Hand" in current.name:
			return true
		current = current.get_parent()
	return false
