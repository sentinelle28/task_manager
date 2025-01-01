extends Panel

const MIN_FONT_SIZE:int = 10
const NORMAL_FONT_SIZE:int = 12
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

func _update_text_size()->void:
	var new_font_size:int = (get_parent().scale.x + get_parent().scale.y)/2
	new_font_size *= -NORMAL_FONT_SIZE
	new_font_size += 36
	if new_font_size < MIN_FONT_SIZE:
		new_font_size = MIN_FONT_SIZE
	add_theme_font_size_override(self.name,new_font_size)
	
	
