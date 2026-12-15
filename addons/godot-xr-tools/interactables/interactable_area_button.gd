@tool
class_name XRToolsInteractableAreaButton
extends Area3D

## Button pressed event
signal button_pressed(button)

## Button released event
signal button_released(button)

## Button object
@export var button := NodePath()

## Son associé au bouton (optionnel, rempli automatiquement si vide)
@export var audio_player: AudioStreamPlayer3D

## Displacement when pressed
@export var displacement : Vector3 = Vector3(0.0, -0.02, 0.0)

## Displacement duration
@export var duration : float = 0.1

## If true, the button is pressed
var pressed : bool = false

## Dictionary of trigger items pressing the button
var _trigger_items := {}

## Tween for animating button
var _tween: Tween

# Node references
@onready var _button: Node3D = get_node(button)

# Button positions
@onready var _button_up := _button.transform.origin
@onready var _button_down := _button_up + displacement


func is_xr_class(xr_name: String) -> bool:
	return xr_name == "XRToolsInteractableAreaButton"


func _ready():
	# Détection automatique du son en fonction du nom du bouton (PushButtonX -> SonX)
	if not Engine.is_editor_hint() and not audio_player:
		var sound_name = name.replace("PushButton", "Son")
		# Cherche d'abord parmi les nœuds frères, puis dans toute la scène
		var node = get_parent().get_node_or_null(sound_name)


	# Connect area signals
	if area_entered.connect(_on_button_entered):
		push_error("Unable to connect button area signal")
	if area_exited.connect(_on_button_exited):
		push_error("Unable to connect button area signal")
	if body_entered.connect(_on_button_entered):
		push_error("Unable to connect button area signal")
	if body_exited.connect(_on_button_exited):
		push_error("Unable to connect button area signal")


func _on_button_entered(item: Node3D) -> void:
	_trigger_items[item] = item

	if !pressed:
		pressed = true

		# Lancement du son associé
		if audio_player:
			audio_player.play()

		if _tween:
			_tween.kill()

		_tween = create_tween()
		_tween.set_trans(Tween.TRANS_LINEAR)
		_tween.set_ease(Tween.EASE_IN_OUT)
		_tween.tween_property(_button, "position", _button_down, duration)

		button_pressed.emit(self)


func _on_button_exited(item: Node3D) -> void:
	_trigger_items.erase(item)

	if pressed and _trigger_items.is_empty():
		pressed = false

		if _tween:
			_tween.kill()

		_tween = create_tween()
		_tween.set_trans(Tween.TRANS_LINEAR)
		_tween.set_ease(Tween.EASE_IN_OUT)
		_tween.tween_property(_button, "position", _button_up, duration)

		button_released.emit(self)


func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()

	if not get_node_or_null(button):
		warnings.append("Button node to animate must be specified")

	if duration <= 0.0:
		warnings.append("Duration must be a positive number")

	return warnings
