extends Node2D

var inspected_card:CardTemplate
var can_drag:bool = false
var shift:Vector2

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
		_movement_procedure()

func _movement_procedure()->void:
	if can_move():
		_move()
	elif Input.is_action_just_released("select") and CardSelector.is_locked:
		CardSelector._change_lock(false)
		CardSelector._reset_card(CardSelector.inspected_card)


func can_move()->bool:
	return Input.is_action_pressed("select") and CardSelector.has_selected_card()

func _move()->void:
	if not CardSelector.is_locked:
		_inspect_card()
		shift = inspected_card.global_position - get_global_mouse_position()
	inspected_card.global_position = get_global_mouse_position() + shift
	
