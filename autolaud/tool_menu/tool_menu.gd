extends CanvasLayer


func _on_open_button_pressed() -> void:
	$OpenMenu.hide()
	$ToolMenu.show()
	



func _on_close_b_utton_pressed() -> void:
	$OpenMenu.show()
	$ToolMenu.hide()


func _on_create_link_button_pressed() -> void:
	CardCreator._create_link()


func _on_create_card_button_pressed() -> void:
	CardCreator._create_card()


func _on_del_link_button_pressed() -> void:
	DelLink._queue_del()
	
func _reset_tool()->void:
	DelLink._reset()
	CardCreator._reset()
	
