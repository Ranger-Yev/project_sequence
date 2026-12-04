extends Node2D


func _on_visibility_changed() -> void:
	if $"..".is_night_survived:
		$WinOrLoose.text = "Y O U    W I N ! ! !"
		$EndMessage.text = "Good Job Soldger! Commander will hear the good news."
	else:
		$WinOrLoose.text = "Y O U  D I E D . . ."
		$EndMessage.text = "Sir, I'm here to report a casualty..."
