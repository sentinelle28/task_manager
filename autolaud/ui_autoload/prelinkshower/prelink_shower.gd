extends Node2D

func _reset()->void:
	hide()
	
func _custom_show()->void:
	show()
	_update_pos()
	scale = CardSelector.get_current_card().scale


func _update_scale()->void:
	pass

func _update_pos()->void:
	global_position = CardSelector.get_current_card().get_middle()

func _process(_delta: float) -> void:
	if visible:
		_update_pos()
