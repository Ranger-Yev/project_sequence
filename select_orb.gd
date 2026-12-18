extends Sprite2D
@onready var selectorb = $"."
@export var scale_range: int
@export var scale_rate: Vector2
@export var scale_max: Vector2
@export var scale_min: Vector2
var mousepos
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mousepos = get_local_mouse_position()
	# if ((x-expression) and (y-expression)) and selectorb.scale < Vector2(1,1):
	if ((mousepos.x < selectorb.position.x + scale_range and mousepos.x > selectorb.position.x - scale_range) and (mousepos.y < selectorb.position.y + 100 and mousepos.y > selectorb.position.y - 100)) and selectorb.scale < Vector2(1,1):
		if selectorb.scale >= scale_max:
			selectorb.scale = scale_max
			return
		selectorb.scale += scale_rate * delta
	elif selectorb.scale > scale_min:
		selectorb.scale -= scale_rate * delta
	else:
		selectorb.scale = scale_min
