extends Sprite2D
@onready var selectorb = $"."
var mousepos
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mousepos = get_local_mouse_position()
	if mousepos - selectorb.position <= Vector2(100,100) and mousepos - selectorb.position >= Vector2(-100,-100) and selectorb.scale < Vector2(1,1):
		selectorb.scale += Vector2(5,5) * delta
	elif selectorb.scale > Vector2(.1,.1):
		selectorb.scale -= Vector2(5,5) * delta
	else:
		selectorb.scale = Vector2(.1,.1)
