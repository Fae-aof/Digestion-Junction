extends CanvasLayer

@onready var pages_parent: Node2D = $"Panel/Pages Parent"
@onready var panel: Panel = $Panel

var current_page = 0
var pages

func _ready() -> void:
	pages = pages_parent.get_children()
	set_pages()

func set_pages():
	for i in pages:
		i.hide()
	pages[current_page].show()

func _on_forward_pressed() -> void:
	if current_page != pages.size() - 1:
		current_page += 1
	set_pages()


func _on_back_pressed() -> void:
	if current_page != 0:
		current_page -= 1
	set_pages()


func _on_guide_button_pressed() -> void:
	if panel.visible:
		panel.hide()
	else:
		panel.show()
