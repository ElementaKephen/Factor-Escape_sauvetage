@tool
extends XRToolsInteractableHandleDriven

## XR Tools Interactable Hinge script
##
## The interactable hinge is a hinge transform node controlled by the
## player through one or more [XRToolsInteractableHandle] instances.

signal hinge_moved(angle)

## Hinge minimum limit
@export var hinge_limit_min: float = -360.0: set = _set_hinge_limit_min

## Hinge maximum limit
@export var hinge_limit_max: float = 360.0: set = _set_hinge_limit_max

## Hinge step size (zero for no steps)
@export var hinge_steps: float = 0.0: set = _set_hinge_steps

## Hinge position
@export var hinge_position: float = 0.0: set = _set_hinge_position

## Default position
@export var default_position: float = 0.0: set = _set_default_position

## If true, the hinge moves to the default position when released
@export var default_on_release: bool = false

const FULL_TURN := TAU
var _rotation_since_melody := 0.0
var _melodie: AudioStreamPlayer3D

# Hinge values in radians
@onready var _hinge_limit_min_rad: float = deg_to_rad(hinge_limit_min)
@onready var _hinge_limit_max_rad: float = deg_to_rad(hinge_limit_max)
@onready var _hinge_steps_rad: float = deg_to_rad(hinge_steps)
@onready var _hinge_position_rad: float = deg_to_rad(hinge_position)
@onready var _default_position_rad: float = deg_to_rad(default_position)


func is_xr_class(xr_name: String) -> bool:
	return xr_name == "XRToolsInteractableHinge" or super(xr_name)


func _ready() -> void:
	super()
	transform = Transform3D(
		Basis.from_euler(Vector3(_hinge_position_rad, 0, 0)),
		Vector3.ZERO
	)

	if released.connect(_on_hinge_released):
		push_error("Cannot connect hinge released signal")

	var scene_root := get_tree().current_scene
	if scene_root == null:
		scene_root = get_tree().root
	_melodie = scene_root.find_child("Melodie", true, false) as AudioStreamPlayer3D
	if _melodie == null:
		push_warning("$../../Melodie")


func _process(_delta: float) -> void:
	if grabbed_handles.is_empty():
		return

	var offset_sum := 0.0
	for item in grabbed_handles:
		var handle := item as XRToolsInteractableHandle
		var to_handle: Vector3 = handle.global_transform.origin * global_transform
		var to_handle_origin: Vector3 = handle.handle_origin.global_transform.origin * global_transform
		to_handle.x = 0.0
		to_handle_origin.x = 0.0
		offset_sum += to_handle_origin.signed_angle_to(to_handle, Vector3.RIGHT)

	var offset := offset_sum / grabbed_handles.size()
	var previous_position := _hinge_position_rad
	move_hinge(_hinge_position_rad + offset)
	
	# Count the player's actual hinge movement, including movement across angle wraps.
	_rotation_since_melody += _hinge_position_rad - previous_position
	while absf(_rotation_since_melody) >= FULL_TURN:
		_rotation_since_melody -= signf(_rotation_since_melody) * FULL_TURN
		if _melodie != null and not _melodie.playing:
			_melodie.play()


func move_hinge(pos: float) -> void:
	pos = _do_move_hinge(pos)
	if pos == _hinge_position_rad:
		return

	_hinge_position_rad = pos
	hinge_position = rad_to_deg(pos)
	emit_signal("hinge_moved", hinge_position)


func _on_hinge_released(_interactable: XRToolsInteractableHinge) -> void:
	if default_on_release:
		move_hinge(_default_position_rad)


func _set_hinge_limit_min(value: float) -> void:
	hinge_limit_min = value
	_hinge_limit_min_rad = deg_to_rad(value)


func _set_hinge_limit_max(value: float) -> void:
	hinge_limit_max = value
	_hinge_limit_max_rad = deg_to_rad(value)


func _set_hinge_steps(value: float) -> void:
	hinge_steps = value
	_hinge_steps_rad = deg_to_rad(value)


func _set_hinge_position(value: float) -> void:
	var pos = _do_move_hinge(deg_to_rad(value))
	hinge_position = rad_to_deg(pos)
	_hinge_position_rad = pos


func _set_default_position(value: float) -> void:
	default_position = value
	_default_position_rad = deg_to_rad(value)


func _do_move_hinge(pos: float) -> float:
	if _hinge_steps_rad:
		pos = round(pos / _hinge_steps_rad) * _hinge_steps_rad

	pos = clamp(pos, _hinge_limit_min_rad, _hinge_limit_max_rad)
	if pos != _hinge_position_rad:
		transform.basis = Basis.from_euler(Vector3(pos, 0.0, 0.0))
	return pos
