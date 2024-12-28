extends Node2D

var inspected_card:CardTemplate
var is_dragging:bool = false
var can_drag:bool = false

func _ready() -> void:
	ToolMenu.connect("change_tool",_change_tool)
	
func _change_tool()->void:
	can_drag = ToolMenu.get_current_tool() == 2

func _inspect_card()->void:
	inspected_card = CardSelector.get_current_card()
	CardSelector._change_lock(true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if can_drag:
		_move()


func _move()->void:
	if Input.is_action_pressed("select"):
		if not CardSelector.is_locked:
			_inspect_card()
		
		if inspected_card!=null: 
			is_dragging = true
			inspected_card.global_position = get_global_mouse_position()
		elif is_dragging:
			inspected_card.global_position = get_global_mouse_position()
		
	elif Input.is_action_just_released("select"):
		CardSelector._change_lock(false)
		is_dragging = false
		inspected_card = null
