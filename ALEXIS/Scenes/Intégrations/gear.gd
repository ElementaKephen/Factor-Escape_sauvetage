extends Node3D

var GearNumber = null
signal Gear_usable # Gear

func _GearInteraction_Button01(Variant):
	GearNumber = 1
	Gear_usable.emit(GearNumber)
	GearNumber = null
	
func _GearInteraction_Button02(Variant):
	GearNumber = 2
	Gear_usable.emit(GearNumber)
	GearNumber = null
	
func _GearInteraction_Button03(Variant):
	GearNumber = 3
	Gear_usable.emit(GearNumber)
	GearNumber = null
	
func _GearInteraction_Button04(Variant):
	GearNumber = 4
	Gear_usable.emit(GearNumber)
	GearNumber = null
