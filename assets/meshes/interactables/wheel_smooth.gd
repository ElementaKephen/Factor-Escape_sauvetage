extends XRToolsInteractableHinge

# Référence vers le lecteur audio (adaptez le chemin si Melodie est ailleurs)
@onready var melodie: AudioStreamPlayer3D = $"../Melodie"

var angle_precedent: float = 0.0
var rotation_cumulee: float = 0.0

func _ready() -> void:
	super()
	# On récupère l'angle de départ de la charnière (en radians ou degrés selon XRTools)
	angle_precedent = hinge_position

func _process(_delta: float) -> void:
	var angle_actuel: float = hinge_position
	
	# Calcul de la différence d'angle entre la frame précédente et maintenant
	# Note : XRToolsInteractableHinge utilise généralement des degrés pour hinge_position
	var delta_angle: float = angle_actuel - angle_precedent
	
	# Gestion du passage de +180° à -180° (ou 360° à 0°) pour éviter un faux saut
	if delta_angle > 180.0:
		delta_angle -= 360.0
	elif delta_angle < -180.0:
		delta_angle += 360.0
		
	rotation_cumulee += delta_angle
	angle_precedent = angle_actuel
	
	# Vérifie si un tour complet (360 degrés) a été effectué (dans un sens ou l'autre)
	if abs(rotation_cumulee) >= 360.0:
		if melodie and not melodie.playing:
			melodie.play()
		
		# Réinitialise le compteur (on garde le surplus pour rester précis)
		rotation_cumulee = fmod(rotation_cumulee, 360.0)
