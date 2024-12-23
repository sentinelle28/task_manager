extends Control

var last_card:CardTemplate
var is_dragging:bool = false
var last_pos:Vector2

var is_selecting_two_card:bool = false

func _inspect_card(card:CardTemplate)->void:
	if is_selecting_two_card:
		CardCreator._add_link_anchor(card)
	else:
		_normal_procedure(card)
		
		
	
func _normal_procedure(card:CardTemplate)->void:
	show()
	if card != last_card:
		global_position = card.get_anchor()
		last_card = card
		_reset_tool()
	elif card == last_card:
		_stop()
		
func _process(_delta: float) -> void:
	if last_card != null:
		global_position = last_card.get_anchor()

func _stop()->void:
	last_card = null
	hide()

func _reset_tool()->void:
	for child in get_children():
		child.inspected_card = last_card
