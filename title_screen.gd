extends Node2D
#Parent Nodes
@onready var start_button = $Start
@onready var controls_button = $Controls
@onready var quit_button = $Quit

#Children Nodes
@onready var controls_textbox = $Controls/Textbox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://main_office.tscn")
	pass # Replace with function body.


func _on_controls_pressed() -> void:
	if not controls_textbox.visible:
		controls_textbox.visible = true
	else: controls_textbox.visible = false
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()

func round_to_dec(num, digit: int):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)
