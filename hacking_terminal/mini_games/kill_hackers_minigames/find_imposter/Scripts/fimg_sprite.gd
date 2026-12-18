extends Node2D

var not_imposter_texture: Texture2D = preload("res://hacking_terminal/mini_games/kill_hackers_minigames/find_imposter/art/icon2.svg")
var imposter_texture: Texture2D = preload("res://hacking_terminal/mini_games/kill_hackers_minigames/find_imposter/art/imposter_sprite.png")

@onready var itself = $"."
@onready var sprite = $sprite

var clicked = false

func _process(_delta: float) -> void:
	
	if sprite.texture == not_imposter_texture:
		sprite.scale = Vector2(0.7, 0.7)
	else:
		sprite.scale = Vector2(0.175, 0.175)

func is_imposter() -> bool:
	if sprite.texture == imposter_texture:
		return true
	return false
	
func set_imposter(is_impster: bool) -> void:
	if is_impster:
		sprite.texture = imposter_texture
		return
	sprite.texture = not_imposter_texture


func _on_click_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		clicked = true
