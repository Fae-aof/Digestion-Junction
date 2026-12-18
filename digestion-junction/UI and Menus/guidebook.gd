extends CanvasLayer

@onready var pages_parent: Node2D = $"Panel/Pages Parent"
@onready var panel: Panel = $Panel
@onready var alert: Sprite2D = $Alert
@onready var alert_2: Sprite2D = $Panel/Alert2

var current_page = 0
var pages
@export var last_page : int

func _ready() -> void:
	panel.hide()
	alert.show()
	pages = pages_parent.get_children()
	for i in pages:
		i.hide()
	pages[current_page].show()

func set_pages():
	for i in pages:
		i.hide()
	pages[current_page].show()

func remove_alerts():
	if pages[current_page].get_child_count() != 0:
		for i in pages[current_page].get_children():
			i.queue_free()

func _on_forward_pressed() -> void:
	remove_alerts()
	if current_page != pages.size() - 1:
		current_page += 1
	if current_page == last_page:
		alert_2.hide()
	set_pages()


func _on_back_pressed() -> void:
	remove_alerts()
	if current_page != 0:
		current_page -= 1
	set_pages()


func _on_guide_button_pressed() -> void:
	if panel.visible:
		panel.hide()
	else:
		alert.hide()
		panel.show()


func _on_close_pressed() -> void:
	remove_alerts()
	panel.hide()
