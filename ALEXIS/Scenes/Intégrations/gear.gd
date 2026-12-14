extends Node3D

@export var gear_usable_01: MeshInstance3D
@export var gear_usable_02: MeshInstance3D
@export var gear_usable_03: MeshInstance3D
@export var gear_usable_04: MeshInstance3D

signal Gear_usable # Gear

func _GearInteraction(GearNumber):
	Gear_usable.emit(GearNumber)
