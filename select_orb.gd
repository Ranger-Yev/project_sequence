extends Sprite2D
@onready var selectorb = $"."
@export var circle_r: int
@export var scale_rate: Vector2
@export var scale_max: Vector2
@export var scale_min: Vector2
var mousepos
var am_clicked = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mousepos = get_local_mouse_position()
	# if ((x-expression) and (y-expression)) and selectorb.scale < Vector2(1,1):
	if (mousepos.x)**2 + (mousepos.y)**2 <= circle_r**2 and selectorb.scale < Vector2(1,1):
		if Input.is_action_just_pressed("click"):
			am_clicked = true
		if selectorb.scale >= scale_max:
			selectorb.scale = scale_max
			return
		selectorb.scale += scale_rate * delta
	elif selectorb.scale > scale_min:
		selectorb.scale -= scale_rate * delta
	else:
		selectorb.scale = scale_min
