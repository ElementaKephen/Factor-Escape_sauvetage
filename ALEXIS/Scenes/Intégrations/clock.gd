extends Node3D
# Rotation for each Gear
@onready var Gear_01: float = -150.0 #Needle_hour (+5h)
@onready var Gear_02: float = 90 #Needle_minutes (-15min)
@onready var Gear_03: float = 90 #Needle_hour (-3h) 
@onready var Gear_04: float = 60 #Needle_minutes (-10min)

@onready var clock_sound_win: AudioStreamPlayer3D = $Clock_sound

# Rotation for win
var Needle_hour_rotation_for_win = Vector3(240, 0, 0)
var Needle_minutes_rotation_for_win = Vector3(90, 0, 0)
signal clock_win

var tween = null

func _GearMoveNeedles(GearNumber):
	if tween:
		return
	else:
		tween = create_tween()
		if GearNumber == 1:
			tween.tween_property($Needles/PIVOT/Needle_hour, "rotation_degrees", Vector3(Gear_01, 0, 0), 2.0).as_relative()
			tween.tween_callback(_CheckRotationAndKillTween)
		elif GearNumber == 2:
			tween.tween_property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Vector3(Gear_02, 0, 0), 2.0).as_relative()
			tween.tween_callback(_CheckRotationAndKillTween)
		elif GearNumber == 3:
			tween.tween_property($Needles/PIVOT/Needle_hour, "rotation_degrees", Vector3(Gear_03, 0, 0), 2.0).as_relative()
			tween.tween_callback(_CheckRotationAndKillTween)
		elif GearNumber == 4:
			tween.tween_property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Vector3(Gear_04, 0, 0), 2.0).as_relative()
			tween.tween_callback(_CheckRotationAndKillTween)
		else:
			tween.kill()
			#print("Something was wrong GearNumber =", GearNumber)


func _CheckRotationAndKillTween():
	# Magie noir
	var current_rotation_hour = $Needles/PIVOT/Needle_hour.rotation_degrees
	current_rotation_hour.x = fposmod(current_rotation_hour.x, 360.0)
	current_rotation_hour.x = round(current_rotation_hour.x)
	$Needles/PIVOT/Needle_hour.rotation_degrees = current_rotation_hour
	
	var current_rotation_minutes = $Needles/PIVOT/Needle_minutes.rotation_degrees
	current_rotation_minutes.x = fposmod(current_rotation_minutes.x, 360.0)
	current_rotation_minutes.x = round(current_rotation_minutes.x)
	$Needles/PIVOT/Needle_minutes.rotation_degrees = current_rotation_minutes
	
	if current_rotation_hour == Needle_hour_rotation_for_win and current_rotation_minutes == Needle_minutes_rotation_for_win:
		clock_win.emit()
		clock_sound_win.play()
	else:
		#print($Needles/PIVOT/Needle_hour.rotation_degrees, $Needles/PIVOT/Needle_minutes.rotation_degrees, Needle_hour_rotation_for_win, Needle_minutes_rotation_for_win)
		tween = null
