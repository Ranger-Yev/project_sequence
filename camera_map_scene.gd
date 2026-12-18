extends Node2D

@onready var cams = $camera_locs
@onready var cams_array = cams.get_children()
var mousepos
var t = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	t += delta * .1
	mousepos = get_local_mouse_position()
