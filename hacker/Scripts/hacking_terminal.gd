extends Node2D

var hacker_scene: PackedScene = preload("res://hacker/hacker.tscn")

@onready var itself = $"."
@onready var hackers = $hackers
@onready var hacker_spawner_timer = $hacker_spawn_timer
@onready var letters = $text_engine/letters
@onready var text_engine = $text_engine
@onready var camera = $Camera2D
@onready var start_position = $start_of_terminal.position
@onready var bg = $haxor_terminal
@onready var x_button = $x_button
@onready var mg_camera = $current_mg/mg_camera

@onready var current_minigame = $current_mg
@onready var parent = itself.get_parent()
@onready var main_office = parent.find_child("main_office")
@onready var main_office_cam = main_office.find_child("Camera2D")

# mini-game scenes
var mg_kh_fi: PackedScene = preload("res://hacker/kill_hackers_minigames/find_imposter/mg_find_imposter.tscn") # Find imposter

var mg_gd_f: PackedScene = preload("res://hacker/capture_data_minigames/fishing_minigame/mg_fishing_data.tscn") # fishing

var mg_kh_list = [mg_kh_fi] # Kill hackers
var mg_gd_list = [mg_gd_f] # Get data

var game_to_play

var color =  Color(1.0, 0.718, 0.0, 1.0)
var ter_std_interface = "yevhenii@yevhenii-B550-EAGLE-WIFI6:~$ " # terminal standard interface
var ter_hack_det = "hackerAlarm -> NEW BREACH DETECTED&" # terminal hacker detected
var ter_rep_hack_str_list = ["hackerAlarm -> found ", " intruders!!!&"] # terminal report for hackers string
var ter_rep_data_str_list = ["dataReport -> currently ", " data left.&"] # terminal report for data string

var ter_mini_game_choice_instruction = ["&'up' or 'a' for anti-hacker mode         | ", " &'down' or 'd' for data recollection mode | "] # instructions for choosing to get data vs delete hackers
var mg_kh_or_gd = true # mini game choice - kill hackers or get data: true == kh, false == gd
var mg_kill_hackers = "" # get data vs kill hackers
var mg_get_data = "" # get data vs kill hackers 
var mg_playing = false

var ter_out = "" # output to terminal

var data = 100.0
var num_of_hackers = 0
var has_hacker = false
var hacker_alarm_color = Color(0.693, 0.027, 0.085, 1.0)

#@onready var test_phase_timer = $test_switcher
#var test_string = "guest@tinkle-tboard-t415e-wifi1:~$ hackerAlarm -> NEW BREACH DETECTED&guest@tinkle-tboard-t415e-wifi1:~$ hackerAlarm -> found x intruders!!!&"
#var test_phase = 0

func _process(_delta: float) -> void:
	text_engine.clear_all_loaded()
	if !mg_playing:
		mg_visual_select_code_cleaner()
	
		ter_out = ter_std_interface + ter_rep_hack_str_list[0] + str(num_of_hackers) + ter_rep_hack_str_list[1]
		ter_out += ter_std_interface + ter_rep_data_str_list[0] + str(data) + ter_rep_data_str_list[1]
		ter_out += ter_std_interface + ter_mini_game_choice_instruction[0] + mg_kill_hackers + ter_mini_game_choice_instruction[1] + mg_get_data
		#print(ter_out)
		#write(font index, string to generate, size (0.0625 is 6x6, 1 is 96x96), start position, color)
		text_engine.write(1, ter_out, 0.0625, start_position + Vector2(0,5), color)
		mg_selector()
	
	#if test_phase_timer.is_stopped():
		#test_phase_timer.start()
	
	if hacker_spawner_timer.is_stopped() and !has_hacker:
		hacker_spawner_timer.start()
		
	if !(hackers.get_children() == []):
		has_hacker = true
		data = hackers.get_children()[0].get_data()
		num_of_hackers = hackers.get_children()[0].get_num_hackers()
		#print(hackers.get_children())
	else:
		has_hacker = false
		if hackers.get_children() != []:
			hackers.get_children()[0].set_num_hackers(1)

func mg_setup() -> void:
	var game_to_set_up = current_minigame.get_child(-1)
	print(game_to_set_up.name)
	match game_to_set_up.name:
		"mg_find_imposter":
			print("imp")
		
		"mg_fishing_data":
			print("fish")
			
	

func mg_selector() -> void: # handles inputs for selecting which set of mini-games player wants to play.
	if camera.enabled == true and Input.is_action_just_pressed("Select"):
		#print("Selected mg")
		if mg_kh_or_gd:
			game_to_play = mg_kh_list.pick_random()
			return
		game_to_play = mg_gd_list.pick_random()
	#print(game_to_play)
	if game_to_play != null:
		mg_run(game_to_play)
		camera.enabled = false
		mg_camera.enabled = true
		mg_setup()
	
	if Input.is_action_just_pressed("Up"):
		mg_kh_or_gd = true
	if Input.is_action_just_pressed("Down"):
		mg_kh_or_gd = false

func mg_visual_select_code_cleaner(): # makes the code in process func look cleaner. That's it.
	mg_kill_hackers = ""
	mg_get_data = ""
	if mg_kh_or_gd:
		mg_kill_hackers = "<"
	else:
		mg_get_data = "<&"

func mg_run(mg) -> void: # starts up a mini-game scene (mg)
	if mg == null:
		#print("Something went wrong. mg is <NULL>")
		pass
	else:
		print("Minigame spawned!")
		var new_mg = mg.instantiate() as Node2D
		print(new_mg)
		current_minigame.add_child(new_mg)
		mg_playing = true

func text_hide_unhide() -> void: # might be a bad name, not sure what else to call it though
	var is_letters_vis = text_engine.get_visibility()
	if is_letters_vis:
		text_engine.hide_unhide(0)
	else:
		text_engine.hide_unhide(1)

#hacker enemies
func _on_hacker_spawn_timer_timeout() -> void:
	var random = randi_range(1,100)
	if hackers.get_children() == [] and !has_hacker and random > 75:
		#print("hacker spwned!")
		var hacker_new_instance = hacker_scene.instantiate() as Node2D
		hackers.add_child(hacker_new_instance)
	elif hackers.get_children() != [] and !has_hacker:
		hackers.get_children()[0].set_num_hackers(1)

func round_to_dec(num, digit: int) -> float:
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

func get_data() -> float:
	return data

func set_data(new_data: float) -> void:
	data = new_data

func _on_x_button_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Left Click"):
		camera.enabled = false
		#print(main_office)
		#print(main_office_cam)
		main_office_cam.enabled = true

#func _on_test_switcher_timeout() -> void:
	#if test_phase == 0:
		#test_string = 'guest@tinkle-tboard-t415e-wifi1:~$ cat letter.tscn
		#&extends AnimatedSprite2D
		#&
		#&@onready var itself = $"."
		#&
		#&func set_color(c: Color):
		#&    itself.modulate = c
		#&func get_let():
		#&    return itself.frame
		#&
		#&func set_let(i: int):
		#&    itself.set_frame(i)
		#'
		#test_phase = 1
	#else:
		#test_string = 'Secondary test string'
		#test_phase = 0
