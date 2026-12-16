extends Node2D

@onready var itself = $"."
@onready var terminal = $haxor_terminal
@onready var hackers = $hackers
@onready var sot = $start_of_text.position # position of 'start of text'
@onready var text_engine = $text_engine

var ter_text_color =  Color(1.0, 0.718, 0.0, 1.0)
var ter_std_interface = "yevhenii@yevhenii-B550-EAGLE-WIFI6:~$ " # terminal standard interface
var ter_out = "" # output to terminal

func _process(_delta: float) -> void:
	text_engine.clear_all_loaded()
	ter_out = ter_std_interface
	# 0 for tink, 1 for prog | string to convert to letters on screen | text scale multi | start position | color
	text_engine.write(1, ter_out, 0.0625, sot + Vector2(0,5), ter_text_color)
	
