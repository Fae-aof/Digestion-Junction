extends CanvasLayer

@onready var level_parent: GridContainer = $"Level Parent"
@onready var score_label: Label = $"Score Label"

func _ready() -> void:
	var level = 1
	for i in level_parent.get_children():
		i.level_scene = "res://Levels/level " + str(level) + ".tscn"
		i.text = str(level)
		i.disabled = !GameManager.unlocked_levels[level]
		level += 1
	score_label.text = "Score: " + str(GameManager.score)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/Start Menu.tscn")
