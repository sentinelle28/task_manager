extends Control

var inspected_card:CardTemplate
var is_mouse_in:bool = false
var is_dragging:bool = false


func _inspect_card(card:CardTemplate)->void:
	show()
	inspected_card = card
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_scale()


func _scale()->void:
	if Input.is_action_pressed("select"):
		if inspected_card!=null and is_mouse_in: 
			is_dragging = true
			inspected_card.global_position = get_global_mouse_position()
		elif is_dragging:
			inspected_card.global_position = get_global_mouse_position()
		
	elif Input.is_action_just_released("select"):
		is_dragging = false


func _on_mouse_entered() -> void:
	is_mouse_in = true


func _on_mouse_exited() -> void:
	is_mouse_in = false
