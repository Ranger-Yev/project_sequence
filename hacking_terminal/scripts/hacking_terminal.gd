extends Node2D

# debug mode variables
@export var debug_mode = false

# node-based variables
@onready var itself = $"."
@onready var terminal = $haxor_terminal
@onready var hackers = $hackers
@onready var sot = $start_of_text.position # position of 'start of text'
@onready var text_engine = $text_engine
@onready var hst = $hackers/hacker_spawn_timer # hacker spawn timer
@onready var data_loss_cd = $hackers/data_loss_cool_down
@onready var hacker_windup = $hackers/hacker_windup # amount of windup before threts become active
@onready var ter_cam = $terminal_cam
@onready var mg = $mini_games
@onready var mg_cam = $mini_games/mg_camera
@onready var cur_mg_parent = $mini_games/cur_game
@onready var letters = $text_engine/letters
@onready var cur_game = $mini_games/cur_game
var chevron: AnimatedSprite2D

# mg nodes
# kill hax
@onready var mg_find_hacker: PackedScene = preload("res://hacking_terminal/mini_games/kill_hackers_minigames/find_imposter/mg_find_imposter.tscn")
@onready var mg_kh_ph1: PackedScene
@onready var mg_kh_ph2: PackedScene

# cap data
@onready var mg_fish: PackedScene = preload("res://hacking_terminal/mini_games/capture_data_minigames/fishing_minigame/mg_fishing_data.tscn")
@onready var mg_tetris: PackedScene = preload("res://hacking_terminal/mini_games/capture_data_minigames/tetris/tetris.tscn")
@onready var mg_gd_ph1: PackedScene

@onready var mg_kh_array = [mg_find_hacker]
@onready var mg_gd_array = [mg_fish]

# globals
@export var difficulty: int = 1 # out of x
var chevron_selector_positions = [Vector2(128.0, 25.0), Vector2(128.0, 65.0)]
var has_chevron = false
var chevron_at_index = -1 # 0 = kh, 1 = gd

# terminal variables
var ter_text_color =  Color(1.0, 0.718, 0.0, 1.0)
var ter_std_interface = "yevhenii@yevhenii-B550-EAGLE-WIFI6:~$ " # terminal standard interface
var ter_picker = false # bool to pick between mini-game and status screens. FALSE (default) == status, TRUE == mini-game picker
var ter_out = "" # output to terminal

# hacker variables
@export var hst_single_time: float = 1.0
@export var hst_populated_time: float = 2.5
@export var num_of_hackers: int
@export var data: float = 100.0
@export var data_loss_percentage = 0.01
@export var hacker_modfier = 0.8

func _process(_delta: float) -> void:
	if !has_chevron:
		text_engine.write(1, "<", 0.0625, Vector2(0,0), ter_text_color)
		letters.get_child(0).reparent(mg)
		has_chevron = true
		mg.get_child(-1).position = Vector2(-12, -12)
		chevron = mg.get_child(-1)
	if debug_mode and !hacker_windup.is_stopped(): print(hacker_windup.time_left)
	if hacker_windup.is_stopped() and data_loss_cd.is_stopped() and debug_mode:
		print("number of hackers!!! ", num_of_hackers)
		print("data ", data)
	if hacker_windup.is_stopped(): # timer ran out
		hacker_process() # handles hacker + data loss logic
	mg_process() # handles all mini game stuff
	mg_monitor() # monitors the mini-games in order to delete uneeded nodes and get keep track of score
	writer_process() # writes to/updates the screen text every frame

# MINI-GAMES side of the code
func mg_process() -> void:
	if Input.is_action_just_pressed("up"): # toggle for ter_picker
		if ter_picker:
			ter_picker = false
			return
		ter_picker = true
	# selector-pointer thing
	if ter_cam.enabled and ter_picker: # moving the pointer
		if chevron_at_index != -1:
			chevron.global_position = chevron_selector_positions[chevron_at_index]
			if Input.is_action_just_pressed("click") or Input.is_action_just_pressed("enter") and cur_game.get_child_count() == 0:
				#print(chevron_at_index)
				var game_to_play
				if chevron_at_index == 0: # kh
					game_to_play = mg_kh_array.pick_random()
				else: # gd
					game_to_play = mg_gd_array.pick_random()
				var new_mg = game_to_play.instantiate() as Node2D
				cur_game.add_child(new_mg)
				new_mg.scale = Vector2(0.5, 0.5)
				ter_cam.enabled = false
				mg_cam.enabled = true
		else: chevron.position = Vector2(-12, -12)

func mg_monitor() -> void:
	if cur_game.get_child_count() != 0:
		var cur_mg = cur_game.get_child(0)
		if cur_mg.game_end:
			mg_cam.enabled = false
			ter_cam.enabled = true
			var mg_status = cur_mg.get_status()
			if typeof(mg_status) == TYPE_BOOL and mg_status == true:
				num_of_hackers -= 1
			else:
				data += mg_status
			cur_mg.queue_free()

# HACKERS side of the code
func hacker_process() -> void: #getting more hackers + running other functions to let data be modified
	if num_of_hackers < 0:
		num_of_hackers = 0
	if hst.is_stopped() and num_of_hackers < 4: 
		if num_of_hackers == 0: 
			hst.start(hst_single_time) 
			var r = randi_range(1,100)
			if r > 50:
				num_of_hackers = 1
		else: 
			hst.start(hst_populated_time)
			var r = randi_range(1,100)
			if r > 90:
				num_of_hackers += 1
	if data_loss_cd.is_stopped():
		data_modification()
		data_loss_cd.start()

func data_modification() -> void: # loss of data
	if data > 100.0:
		data = 100.0
	var data_loss: float
	if num_of_hackers == 1: data_loss = num_of_hackers * (data * data_loss_percentage)
	else: data_loss = (num_of_hackers * hacker_modfier) * (data * data_loss_percentage)
	if num_of_hackers == 0: data_loss = 0
	data_loss = round_to_dec(data_loss, 2)
	data -= data_loss
	if debug_mode: print("data los >>> ", data_loss)

# WRITING to screen side of the code
func writer_process() -> void:
	text_engine.clear_all_loaded() # queue_frees() all letters onscreen/in text engine
	ter_out = "&" + ter_std_interface
	if !ter_picker:
		ter_out += "./status.sh&     data left -> " + str(data) + "&     confirmed network breaches -> " + str(num_of_hackers)
		ter_out += "&     Press the 'up arrow' key to switch to mini-game game select screen..."
	else:
		ter_out += "./security.sh&   REMOVE BREACHES" + "&     FIND THEM&" + "     placeholder&" + "     placeholder&" + "   GET THE DATA BACK&     FIREWALL&" + "     FISH THE DATA&" + "     placeholder&" 
		ter_out += "&Click on one of the groups. One random mini-game will play. Win the game.&Press the 'up arrow' key to return to the status screen."
	# 0 for tink, 1 for prog | string to convert to letters on screen | text scale multi | start position | color
	#print(ter_out)
	text_engine.write(1, ter_out, 0.0625, sot, ter_text_color)

# MATH side of the code
func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

# SIGNALS side of the code
func _on_kill_hackers_1_area_mouse_entered() -> void:
	chevron_at_index = 0

func _on_get_data_1_area_mouse_entered() -> void:
	chevron_at_index = 1
