extends Node2D


@onready var hacking_terminal = $hacking_terminal
@onready var main_office = $main_office
@onready var zero_the_camera_threat = $"Open Cams/0"
@onready var zero_at_your_door = $"main_office/Zero"
@onready var night_timer = $"Night Timer"
@onready var enemy_move_timer = $EnemyMoveTimer
@onready var Threat_Move_Timer = $"ThreatMoveTimer"
@onready var win_or_loose = $"GameOver&YouWin"
@onready var mcht = $minute_clock_hand_timer
@onready var chm = $clock/clock_hand_mins
@onready var chh = $clock/clock_hand_hours
var chance_of_moving = 10
var room_progress = 0
var old_number
var systems_running = 0 # number of systems currently running - for the surge/brown out feature
var is_night_survived = false
var game_over = false
var run_once = false
var can_enemy_move = false

func _process(_delta: float) -> void:
	print("MAIN OFFICE -> ", main_office.cam.enabled)
	print("TERMINAL -> ", main_office.terminal_cam.enabled)
	print("CAMS -> ", main_office.open_cams_cam.enabled)
	if room_progress == 15:
		zero_at_your_door.visible = true
	if game_over:
		get_tree().change_scene_to_file("res://game_over.tscn")
		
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
				print("it should happen now")
			elif randi_range(0,0) <= 10:
				game_over = true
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
			zero_the_camera_threat.global_position = Vector2(11111,555)
		if room_progress == 11:
			zero_the_camera_threat.global_position = Vector2(11651,286)
		if room_progress == 12:
			zero_the_camera_threat.position = Vector2(13400,200)
		if room_progress == 13:
			zero_the_camera_threat.position = Vector2(14400,400)
		if room_progress == 14:
			zero_the_camera_threat.position = Vector2(15400,200)
		if room_progress == 15:
			zero_the_camera_threat.position = Vector2(16660,300)

func _on_night_timer_timeout() -> void:
	win_or_loose.visible = true

func _on_threat_move_timer_timeout() -> void:
	old_number = room_progress

func _on_enemy_move_timer_timeout() -> void:
	can_enemy_move = true

func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

func _on_minute_clock_hand_timer_timeout() -> void:
	mcht.start()
	chm.rotation_degrees += 6.0
	if fmod(chm.rotation_degrees, 360.0) == 0.0 and chm.rotation_degrees != 0.0:
		chh.rotation_degrees += 30.0 
