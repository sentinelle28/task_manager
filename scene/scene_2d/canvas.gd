extends Node2D


func _ready() -> void:
	CardCreator._update_card_stocker($card_stocker)
	CardCreator._update_link_stocker($link_stocker)


func _save()->void:
	pass
	
func _load()->void:
	pass
