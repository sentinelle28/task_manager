extends Button

@export var link_stocker:Node2D

var is_waiting_del:bool = false

func _ready() -> void:
	ToolMenu.connect("change_tool",_change_tool)

func _upload_link_stocker(new_link_stocker:Node2D)->void:
	link_stocker = new_link_stocker

func _change_tool()->void:
	is_waiting_del = ToolMenu.get_current_tool() == 6
	visible = is_waiting_del

func _sort()->void:
	if link_stocker.get_child_count() > 0 and is_waiting_del:
		_custom_sort()
		global_position = link_stocker.get_child(0).get_middle_point()

func _process(_delta: float) -> void:
	if visible:
		_sort()
		
func _custom_sort()->void:
	var closest:Link = link_stocker.get_child(0)
	var mouse_pos:Vector2 = get_global_mouse_position()
	for elt:Link in link_stocker.get_children():
		if mouse_pos.distance_to(elt.get_middle_point()) < mouse_pos.distance_to(closest.get_middle_point()):
			closest = elt
	link_stocker.move_child(closest,0)
	
func _del_link()->void:
	link_stocker.remove_child(link_stocker.get_child(0))
	hide()
	is_waiting_del = false
	
func _reset()->void:
	is_waiting_del = false
	visible = false

func _on_pressed() -> void:
	_del_link()
	hide()
	ToolMenu._end_tool_procedure()
	
