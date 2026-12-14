extends CanvasLayer

@onready var level_parent: GridContainer = $"Level Parent"

func _ready() -> void:
	var level = 1
	for i in level_parent.get_children():
		i.level_scene = "res://Levels/level " + str(level) + ".tscn"
		i.text = str(level)
		i.disabled = !GameManager.lab_levels[level]
		level += 1
