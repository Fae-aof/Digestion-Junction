extends Node

var lab_levels = [null, true]
var score = 0

func _ready() -> void:
	for i in 4:
		lab_levels.append(false)


#list of canvas layers
# layer 7 - Tutorial system
# layer 6 - guidebook
