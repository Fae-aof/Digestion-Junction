extends CanvasLayer

@onready var pause_panel: Panel = $"Pause Panel"

@export var return_scene : String

func _on_pause_pressed() -> void:
	pause_panel.show()
	get_tree().paused = true


func _on_resume_pressed() -> void:
	pause_panel.hide()
	get_tree().paused = false


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(return_scene)
