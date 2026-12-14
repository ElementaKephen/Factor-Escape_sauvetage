extends Area3D

@export var pedal_pivot: Node3D
@export var max_angle_deg: float = 25.0
@export var rotation_axis: Vector3 = Vector3.RIGHT
@export var smooth_speed: float = 15.0
@export var trigger_action: String = "trigger"

signal pedal_pressed(pedal_name: String)
signal pedal_value_changed(pedal_name: String, value: float)

var active_controller: XRController3D = null
var initial_rotation: Vector3
var is_fully_pressed: bool = false

func _ready() -> void:
	if pedal_pivot:
		initial_rotation = pedal_pivot.rotation_degrees
	
	# Écoute à la fois les zones (Area3D) et les mains physiques (Body3D)
	area_entered.connect(_on_object_entered)
	area_exited.connect(_on_object_exited)
	body_entered.connect(_on_object_entered)
	body_exited.connect(_on_object_exited)

func _process(delta: float) -> void:
	if not pedal_pivot:
		return

	var input_value: float = 0.0

	if active_controller:
		input_value = active_controller.get_float(trigger_action)
		
		if input_value >= 0.95 and not is_fully_pressed:
			is_fully_pressed = true
			active_controller.trigger_haptic_pulse("haptic", 100.0, 0.4, 0.1, 0.0)
			pedal_pressed.emit(name)
		elif input_value < 0.8:
			is_fully_pressed = false

	var target_rotation = initial_rotation + (rotation_axis * max_angle_deg * input_value)
	pedal_pivot.rotation_degrees = pedal_pivot.rotation_degrees.lerp(target_rotation, delta * smooth_speed)
	pedal_value_changed.emit(name, input_value)

# Remonte la hiérarchie pour trouver le contrôleur VR peu importe la structure XR Tools
func _find_xr_controller(node: Node) -> XRController3D:
	var current = node
	while current:
		if current is XRController3D:
			return current
		current = current.get_parent()
	return null

func _on_object_entered(obj: Node3D) -> void:
	var controller = _find_xr_controller(obj)
	if controller and not active_controller:
		active_controller = controller
		print("Contrôleur détecté sur ", name, " : ", controller.name)

func _on_object_exited(obj: Node3D) -> void:
	var controller = _find_xr_controller(obj)
	if controller == active_controller:
		active_controller = null
		is_fully_pressed = false
