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
@onready var mg_cam = $mini_games/mg_camera
@onready var cur_mg = $mini_games/cur_game

# globals
@export var difficulty: int = 1 # out of x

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
	if debug_mode and !hacker_windup.is_stopped(): print(hacker_windup.time_left)
	if hacker_windup.is_stopped() and data_loss_cd.is_stopped() and debug_mode:
		print("number of hackers!!! ", num_of_hackers)
		print("data ", data)
	if hacker_windup.is_stopped(): # timer ran out
		hacker_process() # handles hacker + data loss logic
	mg_process() # handles all mini game stuff
	writer_process() # writes to/updates the screen text every frame

# MINI-GAMES side of the code
func mg_process() -> void:
	if Input.is_action_just_pressed("up"): # toggle for ter_picker
		if ter_picker:
			ter_picker = false
			return
		ter_picker = true
	if ter_picker: # selector-pointer thing
		pass

# HACKERS side of the code
func hacker_process() -> void: #getting more hackers + running other functions to let data be modified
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
		ter_out += "./security.sh&   REMOVE BREACHES" + "&     FIND THEM&" + "     placeholder&" + "     placeholder&" + "   GET THE DATA BACK&     FIREWALL&" + "     FISH THE DATA&" + "     placeholder& " 
	# 0 for tink, 1 for prog | string to convert to letters on screen | text scale multi | start position | color
	text_engine.write(1, ter_out, 0.0625, sot, ter_text_color)

# MATH side of the code
func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)
