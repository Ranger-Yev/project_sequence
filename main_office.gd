extends Node2D


@export var dir: int = 0 # directions the player can look. ex: 1 = right, 2 = left, 3 = stright, ect... 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(dir)
	pass


func _on_left_button_pressed() -> void:
	if dir >= 1:
		dir -= 1
	else: pass #error sound


func _on_right_button_pressed() -> void:
	if dir <= 1:
		dir += 1
	else: pass #error sound
