extends Node2D

@onready var fimg_sprite_scene: PackedScene = preload("res://hacker/kill_hackers_minigames/find_imposter/fimg_sprite.tscn")
@onready var all_fimg_sprites = $fimg_sprites_go_here
var limits = [Vector2(0.0, 0.0), Vector2(1152.0, 648.0)]

@export var num_of_fimg_sprites = 5
@export var num_of_fimg_imposters = 1

func _ready() -> void:
	var spawn_markers = $spawn_markers
	var marks_alr_used = []
	while num_of_fimg_sprites > 0:
		for mark in spawn_markers.get_children():
			var r = randi_range(0, 100)
			if num_of_fimg_sprites > 0 and r > 90 and mark.name not in marks_alr_used:
				marks_alr_used.append(mark.name)
				var new_fimg_sprite = fimg_sprite_scene.instantiate() as Node2D
				all_fimg_sprites.add_child(new_fimg_sprite)
				new_fimg_sprite.global_position = mark.global_position
				num_of_fimg_sprites -= 1
		
	var sprites_alr_used = []
	while num_of_fimg_imposters > 0:
		for sprite in all_fimg_sprites.get_children() :
			var r = randi_range(0, 100)
			if num_of_fimg_imposters > 0 and r > 99 and sprite.name not in sprites_alr_used:
				sprites_alr_used.append(sprite.name)
				sprite.set_imposter(1)
				num_of_fimg_imposters -= 1

func _process(_delta: float) -> void:
	pass
