extends Node

@warning_ignore("unused_signal")
signal card_selected(CardTemplate)
var inspected_card:CardTemplate
var is_locked:bool = false



func _upload_new_card(new_card:CardTemplate)->void:
	if not is_locked:
		inspected_card = new_card
		emit_signal("card_selected",new_card)
		inspected_card._set_edit_property(true)

func get_current_card()->CardTemplate:
	return inspected_card

func _del_card()->void:
	inspected_card.queue_free()
	inspected_card = null

func _change_lock(value:bool)->void:
	is_locked = value

func _reset_card(card_possible:CardTemplate)->void:
	if card_possible == inspected_card and not is_locked and has_selected_card():
		inspected_card = null
		
		
	
func has_selected_card()->bool:
	return inspected_card != null

func _process(_delta: float) -> void:
	_do_card_movement()
	_check_update_color()

func _do_card_movement()->void:
	if ToolMenu.current_tool == 0:
		CardMovement._movement_procedure()

		
func _check_update_color()->void:
	if Input.is_action_just_pressed("create") and has_selected_card():
		inspected_card._set_color(ToolMenu.get_current_color())
		
