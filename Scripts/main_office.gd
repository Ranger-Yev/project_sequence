extends Node2D
@onready var cam = $Camera2D
@onready var cam_button = $cam_button
@onready var itself = $"." 
@onready var light = $flashlight
@onready var layout3 = $Layout3
@onready var negative_x_limit = $negative_x_limit
@onready var positive_x_limit = $positive_x_limit
@onready var left_look = $"Camera2D/Left_Look" 
@onready var right_look = $"Camera2D/Right_Look" 
@onready var parent = itself.get_parent()
@onready var open_cams = parent.find_child("Open Cams")
@onready var open_cams_cam = open_cams.find_child("Camera2D")
@onready var hacking_terminal = parent.find_child("hacking_terminal")
@onready var terminal_cam = hacking_terminal.find_child("Camera2D")

var look_sides = 0
var mouse_pos
var lights_on = false
var door_closed = [false, false] # [ left , right ]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	doors_update()
	if Input.is_action_just_pressed("Right Click") and cam.is_current(): # moved from a function because why was this not in process?????
		if lights_on:
			light.visible = false
			lights_on = false
			return
		lights_on = true
		
	mouse_pos = get_global_mouse_position()
	light.position = mouse_pos
	
	if lights_on:
		if 99 > randi_range(0,100):
			light.visible = true
		else:
			light.visible = false

	if look_sides == -1 and left_look.global_position.x > negative_x_limit.global_position.x + 5.0:
		#print("Negative, ", left_look.global_position.x , " : Limit, ", negative_x_limit.global_position.x)
		cam.position.x -= 500*delta
		cam_button.global_position.x -= 500*delta
		
	if look_sides == 1 and right_look.global_position.x < positive_x_limit.global_position.x - 60.0:
		#print("Positive, ", right_look.global_position.x , " : Limit, ", positive_x_limit.global_position.x)
		cam.position.x += 500*delta
		cam_button.global_position.x += 500*delta
	
func _on_left_look_mouse_entered() -> void:
	look_sides = -1

func _on_left_look_mouse_exited() -> void:
	look_sides = 0

func _on_right_look_mouse_entered() -> void:
	look_sides = 1

func _on_right_look_mouse_exited() -> void:
	look_sides = 0

func _on_button_pressed() -> void:
	cam.enabled = false
	open_cams_cam.enabled = true
	light.visible = false
	lights_on = false

func _on_button_area_mouse_entered() -> void: # terminal cam
	terminal_cam.enabled = true
	cam.enabled = false
	light.visible = false
	lights_on = false
	
func doors_update() -> void:
	if door_closed[0] != false or door_closed[1] != false:
		if door_closed[1] == false:
			layout3.frame = 1
		if door_closed[0] == false:
			layout3.frame = 2
	else:
		layout3.frame = 3

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Left Click"):
		if door_closed[0] == false and door_closed[1] == false: door_closed[0] = true
		else: door_closed[0] = false


func _on_right_door_handle_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Left Click"):
		if door_closed[1] == false and door_closed[0] == false: door_closed[1] = true
		else: door_closed[1] = false
