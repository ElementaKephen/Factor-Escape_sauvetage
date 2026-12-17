@tool
class_name DemoSceneBase
extends XRToolsSceneBase
@export var animation_player: AnimationPlayer
@onready var machinerie: AudioStreamPlayer3D = $Machinerie

func _ready():
	super()

	machinerie.play()
	var webxr_interface = XRServer.find_interface("WebXR")
	if webxr_interface:
		XRToolsUserSettings.webxr_primary_changed.connect(self._on_webxr_primary_changed)
		_on_webxr_primary_changed(XRToolsUserSettings.get_real_webxr_primary())

func _on_webxr_primary_changed(webxr_primary: int) -> void:
	# Default to thumbstick.
	if webxr_primary == 0:
		webxr_primary = XRToolsUserSettings.WebXRPrimary.THUMBSTICK

	# Re-assign the action name on all the applicable functions.
	var action_name = XRToolsUserSettings.get_webxr_primary_action(webxr_primary)
	for controller in [$XROrigin3D/LeftHand, $XROrigin3D/RightHand]:
		for n in ["MovementDirect", "MovementTurn", "FunctionTeleport"]:
			var f = controller.get_node_or_null(n)
			if f:
				if "input_action" in f:
					f.input_action = action_name
				if "rotation_action" in f:
					f.rotation_action = action_name

var spin_count = 0
func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("boulon") and spin_count == 0:
		animation_player.play("spin_1")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 1:
		animation_player.play("spin_2")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 2:
		animation_player.play("spin_3")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 3:
		animation_player.play("spin_4")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 4:
		animation_player.play("spin_5")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 5:
		animation_player.play("spin_6")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 6:
		animation_player.play("spin_7")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 7:
		animation_player.play("spin_8")
		await animation_player.animation_finished
		spin_count += 1
	elif area.is_in_group("boulon") and spin_count == 8:
		animation_player.play("spin_9")
		await animation_player.animation_finished
		spin_count += 1
	pass # Replace with function body.
