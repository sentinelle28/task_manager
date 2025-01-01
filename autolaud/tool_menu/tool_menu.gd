extends CanvasLayer

var current_tool:int = 0

@warning_ignore("unused_signal")
signal change_tool
@warning_ignore("unused_signal")
signal saving
@warning_ignore("unused_signal")
signal loading

var is_mouse_in:bool = false

func _process(_delta: float) -> void:
	_repeat()
	
func _repeat()->void:
	if Input.is_action_just_pressed("repeat"):
		_change_tool(current_tool)



func _on_open_button_pressed() -> void:
	$OpenMenu.hide()
	$ToolMenu.show()
	
func _on_close_b_utton_pressed() -> void:
	$OpenMenu.show()
	$ToolMenu.hide()


func _on_create_link_button_pressed() -> void:
	_change_tool(4)
	CardCreator._create_link()


func _on_create_card_button_pressed() -> void:
	_change_tool(5)
	CardCreator._queue_card()
	


func _on_del_link_button_pressed() -> void:
	_change_tool(6)
	
	
	
func _reset_tool()->void:
	CardCreator._reset()
	$new_panel.hide()
	$del_panel.hide()
	$FilePanel.hide()



func _on_move_button_pressed() -> void:
	_change_tool(2)


func _on_scale_button_pressed() -> void:
	_change_tool(3)


func _on_del_card_button_pressed() -> void:
	_change_tool(7)


func _on_save_button_pressed() -> void:
	emit_signal("saving")


func _on_load_button_pressed() -> void:
	emit_signal("loading")


func _on_select_tool_pressed() -> void:
	_change_tool(0)

func _change_tool(value:int)->void:
	_reset_tool()
	current_tool = value
	emit_signal("change_tool")

func get_current_tool()->int:
	return current_tool




func _on_new_button_button_down() -> void:
	var is_pressed:bool = $new_panel.visible
	_reset_tool()
	$new_panel.visible = not is_pressed


func _on_del_button_button_down() -> void:
	var is_pressed:bool = $del_panel.visible
	_reset_tool()
	$del_panel.visible = not is_pressed


func _on_file_button_button_down() -> void:
	var is_pressed:bool = $FilePanel.visible
	_reset_tool()
	$FilePanel.visible = not is_pressed
	


func _on_tool_menu_mouse_entered() -> void:
	is_mouse_in = true


func _on_tool_menu_mouse_exited() -> void:
	is_mouse_in = false

func is_interfering()->bool:
	return is_mouse_in

func get_current_color()->Color:
	return $ToolMenu/ColorPickerButton.color
