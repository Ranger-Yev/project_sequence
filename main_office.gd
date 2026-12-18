extends Node2D


@export var dir: int = 0 # directions the player can look. ex: 1 = right, 2 = left, 3 = stright, ect... 


func _on_left_button_pressed() -> void:
	if dir >= 1:
		dir -= 1
		#button sound
	else: pass #error sound


func _on_right_button_pressed() -> void:
	if dir <= 1:
		dir += 1
		#button sound
	else: pass #error sound


func _on_camera_button_pressed() -> void:
	# disable current camera and switch camera to cameras camera by enableing camera
	# camera poen sound
	pass # Replace with function body.
