extends Node3D

func _ready() -> void:
	for i in range(1, 5):
		# 1. Cherche le bouton (PushButton1..4 ou pedale_01..04)
		var bouton = find_child("PushButton" + str(i), true, false)
		if not bouton:
			bouton = find_child("pedale_0" + str(i), true, false)
			
		# 2. Cherche le son (Son1..4)
		var son = find_child("Son" + str(i), true, false)
		
		# 3. Connecte le signal du bouton au son
		if bouton and son:
			var area = bouton if bouton.has_signal("button_pressed") else bouton.find_child("Area3D", true, false)
			if area and area.has_signal("button_pressed"):
				area.button_pressed.connect(_on_bouton_appuye.bind(son))

func _on_bouton_appuye(_button: Node, son: AudioStreamPlayer3D) -> void:
	son.play()
