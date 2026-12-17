extends Node2D

# debug mode variables
@export var debug_mode = false
var do_once = false

# node-based variables
@onready var itself = $"."
@onready var terminal = $haxor_terminal
@onready var hackers = $hackers
@onready var sot = $start_of_text.position # position of 'start of text'
@onready var text_engine = $text_engine
@onready var hst = $hackers/hacker_spawn_timer # hacker spawn timer
@onready var data_loss_cd = $hackers/data_loss_cool_down
@onready var night_start_windup = $hackers/night_start_windup # amount of windup before threts become active

# all terminal variables
var ter_text_color =  Color(1.0, 0.718, 0.0, 1.0)
var ter_std_interface = "yevhenii@yevhenii-B550-EAGLE-WIFI6:~$ " # terminal standard interface
var ter_out = "" # output to terminal

# hacker variables
@export var hst_single_time: float = 1.0
@export var hst_populated_time: float = 2.5
@export var num_of_hackers: int
@export var data: float = 100.0
@export var data_loss_percentage = 0.01
@export var hacker_modfier = 0.8

func _process(_delta: float) -> void:
	if debug_mode and !night_start_windup.is_stopped(): print(night_start_windup.time_left)
	if night_start_windup.is_stopped() and data_loss_cd.is_stopped() and debug_mode:
		print("number of hackers!!! ", num_of_hackers)
		print("data ", data)
	text_engine.clear_all_loaded()
	if night_start_windup.is_stopped():
		if debug_mode and do_once: print("timer stopped"); do_once = true
		hacker_process()
	ter_out = ter_std_interface
	# 0 for tink, 1 for prog | string to convert to letters on screen | text scale multi | start position | color
	text_engine.write(1, ter_out, 0.0625, sot + Vector2(0,5), ter_text_color)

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

func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)
