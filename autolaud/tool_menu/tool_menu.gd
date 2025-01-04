extends CanvasLayer

var current_tool:int = 0

@warning_ignore("unused_signal")
signal change_tool
@warning_ignore("unused_signal")
signal saving
@warning_ignore("unused_signal")
signal loading

var is_on_repeat_mode:bool = true
var is_mouse_in:bool = false

func _process(_delta: float) -> void:
	_check_repeat()
	_check_save()
	_check_load()
	_check_save_as()
	_check_escape()
	_check_toggle_zoom()
	
func _check_toggle_zoom()->void:
	if Input.is_action_just_pressed("change_zoom_lock"):
		UserInputStats._set_scroll_lock(not UserInputStats.get_scroll_lock())

	
func _check_repeat()->void:
	if Input.is_action_just_pressed("repeat"):
		is_on_repeat_mode = not is_on_repeat_mode

func _check_save()->void:
	if Input.is_action_just_pressed("quick_save"):
		_do_save_procedure()
	
func _check_load()->void:
	if Input.is_action_just_pressed("quick_load"):
		_do_load_procedure()
		
func _check_save_as()->void:
	if Input.is_action_just_pressed("save_as"):
		Filerelated._reset()
		_do_save_procedure()
		
func _check_escape()->void:
	if Input.is_action_just_pressed("escape") and current_tool != 0:
		_change_tool(0)

func _on_open_button_pressed() -> void:
	$OpenMenu.hide()
	$ToolMenu.show()
	
func _on_close_b_utton_pressed() -> void:
	$OpenMenu.show()
	$ToolMenu.hide()


func _on_create_link_button_pressed() -> void:
	_change_tool(4)

func _on_create_card_button_pressed() -> void:
	_change_tool(5)
	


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
	
	_do_save_procedure()


func _on_load_button_pressed() -> void:
	Filerelated._reset()
	_do_load_procedure()


func _on_select_tool_pressed() -> void:
	_change_tool(0)

func _do_load_procedure()->void:
	_change_tool(0)
	emit_signal("loading")


func _do_save_procedure()->void:
	_change_tool(0)
	emit_signal("saving")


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

func _end_tool_procedure()->void:
	if is_on_repeat_mode:
		_change_tool(current_tool)
	else:
		_change_tool(0)


func _on_color_picker_button_pressed() -> void:
	_change_tool(9)
