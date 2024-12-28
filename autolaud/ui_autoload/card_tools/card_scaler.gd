extends Node2D

var inspected_card:CardTemplate
var is_scaling:bool = false
var can_drag:bool = false
var last_pos:Vector2

func _ready() -> void:
	ToolMenu.connect("change_tool",_change_tool)
	
func _change_tool()->void:
	can_drag = ToolMenu.get_current_tool() == 3

func _inspect_card()->void:
	inspected_card = CardSelector.get_current_card()
	CardSelector._change_lock(true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if can_drag:
		_scale()


func _scale()->void:
	if Input.is_action_pressed("select"):
		if not CardSelector.is_locked:
			_inspect_card()
			last_pos = get_global_mouse_position()
		
		if inspected_card!=null: 
			is_scaling = true
			inspected_card.global_position = get_global_mouse_position()
		elif is_scaling:
			var movement_vector:Vector2 = (get_global_mouse_position() - last_pos)
			var current_scale:Vector2 = lerp(inspected_card.get_scale(),inspected_card.get_scale()+movement_vector,UserInputStats.get_smoothness())
			if Input.is_action_pressed("equalize"):
				var med:float = (current_scale.x+current_scale.y)/2
				current_scale = Vector2(med,med)
			
				current_scale = get_clamp_scale(current_scale)
				inspected_card.set_scale(current_scale)
		last_pos = get_global_mouse_position()
	elif Input.is_action_just_released("select"):
		CardSelector._change_lock(false)
		is_scaling = false
		inspected_card = null
		
func get_clamp_scale(new_scale:Vector2)->Vector2:
	return new_scale.clamp(Vector2(0.1,0.1),Vector2(10,10))
