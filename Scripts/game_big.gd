extends Node2D

<<<<<<< HEAD
@export var debug_prints = true
=======

>>>>>>> 890e30dadc4c908ed47aafaa28d7af77b33e714f
@onready var hacking_terminal = $hacking_terminal
@onready var main_office = $main_office
@onready var zero_the_camera_threat = $"Open Cams/0"
@onready var zero_at_your_door = $"main_office/Zero"
@onready var night_timer = $"Night Timer"
@onready var enemy_move_timer = $EnemyMoveTimer
@onready var Threat_Move_Timer = $"ThreatMoveTimer"
@onready var win_or_loose = $"GameOver&YouWin"
<<<<<<< HEAD
@onready var win_or_loose_text_s = $"GameOver&YouWin/EndMessage"
@onready var win_or_loose_text_b = $"GameOver&YouWin/WinOrLoose"
@onready var win_or_loose_cam = $"GameOver&YouWin/Camera2D"
@onready var zeros_waiting = $"Zero'sWaitTimer"
var chance_of_moving = false
var room_progress = 13
=======
@onready var mcht = $minute_clock_hand_timer
@onready var chm = $clock/clock_hand_mins
@onready var chh = $clock/clock_hand_hours
var chance_of_moving = 10
var room_progress = 0
>>>>>>> 890e30dadc4c908ed47aafaa28d7af77b33e714f
var old_number
var systems_running = 0 # number of systems currently running - for the surge/brown out feature
var is_night_survived = false
var game_over = false
var run_once = false
var can_enemy_move = false

func _process(_delta: float) -> void:
	if room_progress == 15:
		zero_at_your_door.visible = true
	if game_over:
		_on_gameover_or_win()
		
	
		
	if room_progress <= 0:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 1
				can_enemy_move = false
	if room_progress == 1:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 2
				can_enemy_move = false
	if room_progress == 2:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 3
				can_enemy_move = false
	if room_progress == 3:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 4
				can_enemy_move = false
	if room_progress == 4:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 5
				can_enemy_move = false
	if room_progress == 5:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 6
				can_enemy_move = false
	if room_progress == 6:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 7
				can_enemy_move = false
	if room_progress == 7:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 8
				can_enemy_move = false
	if room_progress == 8:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 9
				can_enemy_move = false
	if room_progress == 9:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 10
				can_enemy_move = false
	if room_progress == 10:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 11
				can_enemy_move = false
	if room_progress == 11:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 12
				can_enemy_move = false
	if room_progress == 12:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 13
				can_enemy_move = false
	if room_progress == 13:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,10000) <= 10:
				room_progress = 14
				can_enemy_move = false
	if room_progress == 14:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if randi_range(0,1000) <= 10:
				room_progress = 15
				can_enemy_move = false
	if room_progress == 15:
		if not can_enemy_move:
			if enemy_move_timer.is_stopped():
				enemy_move_timer.start()
		if can_enemy_move:
			if main_office.door_closed[0] == true: # if the left door is closed
				if !can_enemy_move: 
					zeros_waiting.start()
					can_enemy_move = true
				if zeros_waiting.is_stopped():
					room_progress = 0
					can_enemy_move = false
			elif randi_range(0,0) <= 10:
				game_over = true
			else: pass
	if room_progress != old_number:
		if room_progress == 0:
			zero_the_camera_threat.position = Vector2(600,400)
		if room_progress == 1:
			zero_the_camera_threat.position = Vector2(1500,550)
		if room_progress == 2:
			zero_the_camera_threat.position = Vector2(3150,400)
		if room_progress == 3:
			zero_the_camera_threat.position = Vector2(4000,550)
		if room_progress == 4:
			zero_the_camera_threat.position = Vector2(4900,250)
		if room_progress == 5:
			zero_the_camera_threat.position = Vector2(6400,300)
		if room_progress == 6:
			zero_the_camera_threat.position = Vector2(7400,120)
		if room_progress == 7:
			zero_the_camera_threat.position = Vector2(8400,230)
		if room_progress == 8:
			zero_the_camera_threat.position = Vector2(9400,300)
		if room_progress == 9:
			zero_the_camera_threat.position = Vector2(10400,550)
		if room_progress == 10:
<<<<<<< HEAD
			zero_the_camera_threat.position = Vector2(11800,300)
		if room_progress == 11:
			zero_the_camera_threat.position = Vector2(12000,150)
=======
			zero_the_camera_threat.global_position = Vector2(11111,555)
		if room_progress == 11:
			zero_the_camera_threat.global_position = Vector2(11651,286)
>>>>>>> 890e30dadc4c908ed47aafaa28d7af77b33e714f
		if room_progress == 12:
			zero_the_camera_threat.position = Vector2(13400,200)
		if room_progress == 13:
			zero_the_camera_threat.position = Vector2(14400,400)
		if room_progress == 14:
			zero_the_camera_threat.position = Vector2(15400,200)
		if room_progress == 15:
			zero_the_camera_threat.position = Vector2(16660,300)
<<<<<<< HEAD
			pass # Zero Gonna Slime You

=======
>>>>>>> 890e30dadc4c908ed47aafaa28d7af77b33e714f

func _on_night_timer_timeout() -> void:
	win_or_loose.visible = true

func _on_threat_move_timer_timeout() -> void:
	old_number = room_progress

func _on_enemy_move_timer_timeout() -> void:
	can_enemy_move = true

func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)
<<<<<<< HEAD
	
	

func _on_gameover_or_win() -> void:
	get_viewport().get_camera_2d().enabled = false #whatever current cam it is, it's gonna be false!
	win_or_loose_cam.enabled = true
	if is_night_survived:
		win_or_loose_text_b.text = "Y O U    W I N ! ! !"
		win_or_loose_text_s.text = "Good Job Soldger! Commander will hear the good news."
	else:
		win_or_loose_text_b.text = "Y O U  D I E D . . ."
		win_or_loose_text_s.text = "Sir, I'm here to report a casualty..."
=======

func _on_minute_clock_hand_timer_timeout() -> void:
	mcht.start()
	chm.rotation_degrees += 6.0
	if fmod(chm.rotation_degrees, 360.0) == 0.0 and chm.rotation_degrees != 0.0:
		chh.rotation_degrees += 30.0 
>>>>>>> 890e30dadc4c908ed47aafaa28d7af77b33e714f
