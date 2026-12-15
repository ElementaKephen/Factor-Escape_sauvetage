extends Node3D
# Rotation for each Gear
@onready var Gear_01: float = -150.0 #Needle_hour (+5h)
@onready var Gear_02: float = 90 #Needle_minutes (-15min)
@onready var Gear_03: float = 90 #Needle_hour (-3h) 
@onready var Gear_04: float = 60 #Needle_minutes (-10min) 

# Rotation for win
var Needle_hour_rotation_for_win = 90
var Needle_minutes_rotation_for_win = -150

var tween = null

func _GearMoveNeedles(GearNumber):
	if tween:
		return
	else:
		tween = create_tween()
		if GearNumber == 1:
			tween.tween_property($Needles/PIVOT/Needle_hour, "rotation_degrees", Vector3(Gear_01, 0, 0), 2.0).as_relative()
			tween.tween_callback(_killTween)
		elif GearNumber == 2:
			tween.tween_property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Vector3(Gear_02, 0, 0), 2.0).as_relative()
			tween.tween_callback(_killTween)
		elif GearNumber == 3:
			tween.tween_property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Vector3(Gear_03, 0, 0), 2.0).as_relative()
			tween.tween_callback(_killTween)
		elif GearNumber == 4:
			tween.tween_property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Vector3(Gear_04, 0, 0), 2.0).as_relative()
			tween.tween_callback(_killTween)
		else:
			tween.kill()
			print("Something was wrong GearNumber =", GearNumber)
		
func _killTween():
	tween = null
