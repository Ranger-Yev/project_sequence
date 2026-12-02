extends Node2D

@onready var scary_bro = $"Scary Bro"
@onready var static_effect = $static
@onready var icon = $Icon
@onready var icon_timer = $"Icon timer"
@onready var m1 = $M1
@onready var m2 = $M2
@onready var m3 = $M3
@onready var camera = $Camera2D
@onready var instructions = $Camera2D/BigBackground

var frame_count = 0
var modulate_num = 0

func _ready() -> void:
	icon.position = m1.position
func _process(_delta: float) -> void:
	if (instructions.visible == true and Input.is_action_just_pressed("ui_accept")) or Input.is_action_just_pressed("Left Click"):
		scary_bro.visible = false
	# Up
	if Input.is_action_just_pressed("ui_down"):
		if icon.position == m1.position:
			icon.position = m2.position
		elif icon.position == m2.position:
			icon.position = m3.position
		else: 
			pass
	
	# Down
	if Input.is_action_just_pressed("ui_up"):
		if icon.position == m3.position:
			icon.position = m2.position
		elif icon.position == m2.position:
			icon.position = m1.position
		else: 
			pass
	
	# Selector
	if Input.is_action_just_pressed("ui_accept"):
		if icon.position == m1.position:
			camera.enabled = true
			instructions.visible = true
		elif icon.position == m2.position:
			pass
		else: get_tree().quit()


	frame_count += 1 # This has something to do with yev's static background 
	if frame_count % 5 == 0 and frame_count != 0:
		frame_count = 0
		static_effect.global_position.x += 10 * randf_range(1, 10)
		static_effect.global_position.y += 10 * randf_range(1, 4)
	if static_effect.global_position.x > 500:
		static_effect.global_position.x = 0
	if static_effect.global_position.y > 125:
		static_effect.global_position.y = 0
		
	
	

	_instructonmodulator(_delta)

func _instructonmodulator(_delta):
	if scary_bro.visible != true:
		modulate_num += 100*_delta
		if modulate_num >= 10:
			if instructions.modulate.r <= -.1:
				get_tree().change_scene_to_file("res://game_big.tscn")
			instructions.modulate -= Color(.1,.1,.1,0)
			print(instructions.modulate)
			modulate_num = 0

func _on_special_timer_timeout() -> void: # Sprite static effect normal if 90 is greater than a random number from 1 to 100. Specal frame otherwise
	if randf_range(1,100) >= 90:
		scary_bro.frame = randf_range(17,24)
	else:
		scary_bro.frame = randf_range(1,16)
