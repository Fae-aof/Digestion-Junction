extends Node

var lab_levels = [null, true]

func _ready() -> void:
	for i in 4:
		lab_levels.append(false)
