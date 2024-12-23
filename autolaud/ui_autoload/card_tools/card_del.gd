extends Control

var inspected_card:CardTemplate




func _on_button_pressed() -> void:
	inspected_card.queue_free()
	CardToolManager._stop()
