extends Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ToolMenu.connect("change_tool",_change_edit_property)
	modulate = ToolMenu.get_current_color()

func _change_edit_property()->void:
	if ToolMenu.get_current_tool() == 1:
		$TextEdit.editable = true
		$TextEdit.mouse_filter = MouseFilter.MOUSE_FILTER_STOP
	else:
		$TextEdit.editable = false
		$TextEdit.mouse_filter = MouseFilter.MOUSE_FILTER_IGNORE

func _change_edit(value:bool)->void:
	$TextEdit.editable = value
	if value:
		$TextEdit.mouse_filter = MouseFilter.MOUSE_FILTER_STOP
	else:
		$TextEdit.mouse_filter = MouseFilter.MOUSE_FILTER_IGNORE

func _set_color(color:Color):
	modulate = color
	
func get_color()->Color:
	return modulate
