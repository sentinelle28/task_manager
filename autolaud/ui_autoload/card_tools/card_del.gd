extends Control

var inspected_card:CardTemplate




func _on_button_pressed() -> void:
	_verify_link()
	inspected_card.queue_free()
	CardToolManager._stop()


func _verify_link()->void:
	for link:Link in CardCreator.link_stocker.get_children():
		if link.link_1 == inspected_card or link.link_2 == inspected_card:
			CardCreator.link_stocker.remove_child(link)
