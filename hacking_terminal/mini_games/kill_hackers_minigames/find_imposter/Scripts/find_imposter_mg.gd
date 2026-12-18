extends Node2D

@onready var fimg_sprite_scene: PackedScene = preload("res://hacking_terminal/mini_games/kill_hackers_minigames/find_imposter/fimg_sprite.tscn")
@onready var all_fimg_sprites = $fimg_sprites_go_here
var limits = [Vector2(-576.0, -324.0), Vector2(576.0, 324.0)]

@onready var num_of_fimg_sprites = 5
@onready var num_of_fimg_imposters = 1

@onready var text_engine = $"./../../../text_engine"

var text_pos: Vector2
var text_pos_offset = Vector2(1000, 0)

var win_text = "You spotted the imposter! 1 hacker loses their life."
var lose_text = "You did not spot the imposter. Try again."

var game_end = false
var game_won = false

func _ready() -> void:
	if num_of_fimg_sprites > 20:
		num_of_fimg_sprites = 20
	if num_of_fimg_imposters > num_of_fimg_sprites or num_of_fimg_imposters > int(float(num_of_fimg_sprites) / 2):
		num_of_fimg_imposters = int(float(num_of_fimg_sprites) / 2) - 1
	
	var spawn_markers = $spawn_markers
	var marks_alr_used = []
	while num_of_fimg_sprites > 0:
		for mark in spawn_markers.get_children():
			var r = randi_range(0, 100)
			if num_of_fimg_sprites > 0 and r > 90 and mark.name not in marks_alr_used:
				marks_alr_used.append(mark.name)
				var new_fimg_sprite = fimg_sprite_scene.instantiate() as Node2D
				all_fimg_sprites.add_child(new_fimg_sprite)
				new_fimg_sprite.position = mark.position
				num_of_fimg_sprites -= 1
	var sprites_alr_used = []
	while num_of_fimg_imposters > 0:
		for sprite in all_fimg_sprites.get_children() :
			var r = randi_range(0, 100)
			if num_of_fimg_imposters > 0 and r > 99 and sprite.name not in sprites_alr_used:
				sprites_alr_used.append(sprite.name)
				sprite.set_imposter(1)
				num_of_fimg_imposters -= 1
	for sprite in all_fimg_sprites.get_children():
		if sprite.is_imposter():
			sprite.scale = Vector2(0.4, 0.4)
		else:
			sprite.scale = Vector2(2.0, 2.0)

func _process(_delta: float) -> void:
	if !game_end:
		for sprite in all_fimg_sprites.get_children():
			if sprite.clicked == true:
				game_end = true
				if sprite.is_imposter():
					text_engine.write(1, win_text, 0.126, text_pos + text_pos_offset, Color(0.137, 0.313, 0.845, 1.0))
					game_won = true
				elif !sprite.is_imposter():
					text_engine.write(1, lose_text, 0.126, text_pos + text_pos_offset, Color(0.651, 0.196, 0.213, 1.0))
	else:
		for sprite in all_fimg_sprites.get_children():
			sprite.queue_free()

func get_status() -> bool:
	return game_won
