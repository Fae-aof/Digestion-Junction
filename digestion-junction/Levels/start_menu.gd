extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_solutions_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/Lab Level Menu.tscn")

func _on_track_pressed() -> void:
	get_tree().change_scene_to_file("res://Digestion Track/track_level.tscn")
