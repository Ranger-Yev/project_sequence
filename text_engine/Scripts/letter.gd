extends AnimatedSprite2D
@onready var itself = $"."
var am_clicked = false

func set_color(c: Color):
	itself.modulate = c
	
func get_let():
	return itself.frame
	
func set_let(i: int):
	itself.set_frame(i)
