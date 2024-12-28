extends Node

signal card_selected(CardTemplate)
var inspected_card:CardTemplate
var is_locked:bool = false

func _upload_new_card(new_card:CardTemplate)->void:
	if not is_locked:
		inspected_card = new_card
		emit_signal("card_selected",new_card)

func get_current_card()->CardTemplate:
	return inspected_card
	
func _del_card()->void:
	inspected_card.queue_free()
	inspected_card = null

func _change_lock(value:bool)->void:
	is_locked = value

func _reset_card()->void:
	inspected_card = null
	
func selected_card()->bool:
	return inspected_card != null
