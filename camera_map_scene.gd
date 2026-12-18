extends Node2D

@onready var camera_orb = $CameraOrb
@onready var elevator_p = $Elevator_P
@onready var main_entrance = $Main_Entrance
@onready var main_entrance_hallway = $Main_Entrance_Hallway
@onready var lobby = $Lobby
@onready var production = $Production
@onready var head_of_production = $Head_of_Production
@onready var storage = $Storage
@onready var records = $Records
@onready var admin = $Admin
@onready var head_of_admin = $Head_of_Production
@onready var rec_center_left = $Rec_Center_Left
@onready var rec_center_right = $Rec_Center_Right
@onready var elevator_d_hallway = $Elevator_D_Hallway
@onready var dorms = $Dorms
@onready var labratories = $Laboratories
@onready var labratories_colapsed = $Laboratories_colapsed


var mousepos
var t = 0.0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	t += delta * .1
	
	mousepos = get_local_mouse_position()
	
	if Input.is_action_just_pressed("click"):
		if mousepos - production.position <= Vector2(100,100) and mousepos - production.position >= Vector2(-100,-100):
			camera_orb.position = camera_orb.position.lerp(production.position,t)

	pass
