extends CanvasLayer

@export var panels : Array[Panel]

var panel_num = 0


func _ready() -> void:
	show()
	for i in panels:
		i.hide()
	panels[0].show()
	get_tree().paused = true

func _on_next_pressed() -> void:
	panels[panel_num].hide()
	panel_num += 1
	if panel_num < panels.size():
		panels[panel_num].show()
	else:
		get_tree().paused = false
		queue_free()
