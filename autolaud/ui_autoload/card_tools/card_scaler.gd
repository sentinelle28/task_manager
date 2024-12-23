extends Control

var inspected_card:CardTemplate

var is_mouse_in:bool = false
var last_pos:Vector2
var is_scaling:bool = false

func _inspect_card(card:CardTemplate)->void:
	show()
	inspected_card = card
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_scale()


func _scale()->void:
	if Input.is_action_pressed("select") and inspected_card!=null and is_mouse_in:
		if not is_scaling:
			last_pos = get_global_mouse_position()
			is_scaling = true
			
		var movement_vector:Vector2 = (get_global_mouse_position() - last_pos)
		var current_scale:Vector2 = lerp(inspected_card.get_scale(),inspected_card.get_scale()+movement_vector,UserInputStats.get_smoothness())
		if Input.is_action_pressed("equalize"):
			var med:float = (current_scale.x+current_scale.y)/2
			current_scale = Vector2(med,med)
			
		current_scale = get_clamp_scale(current_scale)
		inspected_card.set_scale(current_scale)
		
		last_pos = get_global_mouse_position()
		
	elif Input.is_action_just_released("select"):
		is_scaling = false
	
func get_clamp_scale(new_scale:Vector2)->Vector2:
	return new_scale.clamp(Vector2(0.1,0.1),Vector2(10,10))
	

func _on_mouse_entered() -> void:
	is_mouse_in = true


func _on_mouse_exited() -> void:
	is_mouse_in = false
