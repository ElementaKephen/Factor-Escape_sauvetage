extends Node3D

signal crank_turned(delta_deg: float, total_deg: float)

@export var handle: XRToolsInteractableHandle
@export var friction: float = 2.0      # ralentissement après relâche
@export var min_speed: float = 5.0     # deg/s sous lequel on s'arrête

var total_deg: float = 0.0
var speed_deg: float = 0.0             # vitesse angulaire (deg/s)

var _hand: Node3D = null
var _last_angle: float = 0.0

func _ready() -> void:
	handle.picked_up.connect(_on_grab)
	handle.dropped.connect(_on_release)

func _on_grab(_pickable) -> void:
	_hand = handle.get_picked_up_by()
	_last_angle = _hand_angle()

func _on_release(_pickable) -> void:
	_hand = null

func _hand_angle() -> float:
	var p := to_local(_hand.global_position)
	return atan2(p.y, p.x)             # plan XY, rotation autour de Z

func _process(delta: float) -> void:
	if _hand:
		var d := wrapf(_hand_angle() - _last_angle, -PI, PI)  # évite le saut ±180°
		rotate_object_local(Vector3.BACK, d)
		_last_angle = _hand_angle()    # recalcul, car le repère local a tourné
		speed_deg = rad_to_deg(d) / delta
		_apply(rad_to_deg(d))
	elif absf(speed_deg) > min_speed:
		speed_deg = lerpf(speed_deg, 0.0, friction * delta)   # inertie
		var d_deg := speed_deg * delta
		rotate_object_local(Vector3.BACK, deg_to_rad(d_deg))
		_apply(d_deg)
	else:
		speed_deg = 0.0

func _apply(d_deg: float) -> void:
	total_deg += d_deg
	crank_turned.emit(d_deg, total_deg)
