extends Area2D

class_name User

var current_card:CardTemplate

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_update_pos()
	_select_card()

func _update_pos()->void:
	global_position = get_global_mouse_position()

func _select_card()->void:
	if Input.is_action_just_pressed("select"):
		if current_card != null:
			CardScaler._inspect_card(current_card)
			current_card = null


func get_pos()->Vector2:
	return global_position


func _on_area_entered(area: Area2D) -> void:
	if area is CardHitbox:
		current_card = area.get_card_template()


func _on_area_exited(area: Area2D) -> void:
	if area is CardHitbox:
		if area.get_card_template() == current_card:
			current_card = null
