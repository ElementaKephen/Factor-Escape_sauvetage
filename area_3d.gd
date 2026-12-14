extends Area3D

# --- Paramètres configurables dans l'inspecteur ---
@export var pedal_pivot: Node3D # Glissez ici le nœud parent qui sert de pivot
@export var max_angle_deg: float = 25.0 # Angle d'enfoncement maximum
@export var rotation_axis: Vector3 = Vector3.RIGHT # Axe de rotation (X par défaut)
@export var smooth_speed: float = 15.0 # Vitesse de réaction et de retour
@export var trigger_action: String = "trigger" # Nom de l'action dans OpenXR

# --- Signaux pour déclencher des effets dans le reste de votre jeu ---
signal pedal_pressed(pedal_name: String)
signal pedal_value_changed(pedal_name: String, value: float)

var active_controller: XRController3D = null
var initial_rotation: Vector3
var is_fully_pressed: bool = false

func _ready() -> void:
	# Sauvegarde de l'angle de repos
	if pedal_pivot:
		initial_rotation = pedal_pivot.rotation_degrees
	
	# Connexion automatique des signaux de zone
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _process(delta: float) -> void:
	if not pedal_pivot:
		return

	var input_value: float = 0.0

	# Si un contrôleur est sur la pédale, on lit la pression analogique (0.0 à 1.0)
	if active_controller:
		input_value = active_controller.get_float(trigger_action)
		
		# Gestion du retour haptique (vibration) au clic complet
		if input_value >= 0.95 and not is_fully_pressed:
			is_fully_pressed = true
			active_controller.trigger_haptic_pulse("haptic", 100.0, 0.4, 0.1, 0.0)
			pedal_pressed.emit(name)
		elif input_value < 0.8:
			is_fully_pressed = false

	# Calcul et application de la rotation lissée
	var target_rotation = initial_rotation + (rotation_axis * max_angle_deg * input_value)
	pedal_pivot.rotation_degrees = pedal_pivot.rotation_degrees.lerp(target_rotation, delta * smooth_speed)
	
	pedal_value_changed.emit(name, input_value)

# Détection de l'entrée du contrôleur VR (nécessite une Area3D sur vos XRController3D)
func _on_area_entered(area: Area3D) -> void:
	var controller = area.get_parent() as XRController3D
	if controller and not active_controller:
		active_controller = controller

# Détection de la sortie du contrôleur VR
func _on_area_exited(area: Area3D) -> void:
	var controller = area.get_parent() as XRController3D
	if controller == active_controller:
		active_controller = null
		is_fully_pressed = false
