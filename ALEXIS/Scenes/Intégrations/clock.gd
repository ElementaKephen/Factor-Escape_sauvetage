extends Node3D
# Rotation for each Gear
@onready var Gear_01: int = -150 #Needle_hour (+5h)
@onready var Gear_02: int = 90 #Needle_minutes (-15min)
@onready var Gear_03: int = 90 #Needle_hour (-3h) 
@onready var Gear_04: int = 60 #Needle_minutes (-10min) 

# Rotation for win
var Needle_hour_rotation_for_win = 90
var Needle_minutes_rotation_for_win = -150

var tween

func _GearMoveNeedles(GearNumber):
	tween = create_tween()
	if GearNumber == 1:
		tween.tween_property($Needles/PIVOT/Needle_hour, "rotation_degrees", Gear_01, 1)
	elif GearNumber == 2:
		tween.teewn.property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Gear_02, 1)
	elif GearNumber == 3:
		tween.teewn.property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Gear_03, 1)
	elif GearNumber == 4:
		tween.teewn.property($Needles/PIVOT/Needle_minutes, "rotation_degrees", Gear_04, 1)
	else:
		tween.kill()
		print("Something was wrong GearNumber =", GearNumber)
