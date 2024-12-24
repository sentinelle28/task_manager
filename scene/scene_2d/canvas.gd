extends Node2D

var array_of_card:Array[CardTemplate] = []
var array_of_link:Array[Link] = []

@export var card_prefab:PackedScene


func _ready() -> void:
	CardCreator._update_card_stocker($card_stocker)
	CardCreator._update_link_stocker($link_stocker)
	_load()


func _save()->void:
	var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.WRITE)
	array_of_card = get_cards()
	array_of_link = get_links()
	file.store_var(array_of_card,true)
	file.store_var(array_of_link,true)
	
func _load()->void:
	if FileAccess.file_exists(Filerelated.get_file_path()):
		var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.READ)
		array_of_card = file.get_var(true)
		array_of_link = file.get_var(true)
		_update_data()
		

func _update_data()->void:
	for card:CardTemplate in array_of_card:
		var new_card:CardTemplate = card_prefab.instantiate()
		new_card.global_position = card.global_position
		new_card.scale = card.global_position
		new_card._set_text(card.text)
		$card_stocker.add_child(new_card)
	"""
	for link:Link in array_of_link:
		var new_link:Link = link.duplicate()
		
		$card_stocker.add_child(new_link)"""
	array_of_card.clear()
	array_of_link.clear()

func get_cards()->Array[CardTemplate]:
	var array:Array[CardTemplate] = []
	for elt:CardTemplate in $card_stocker.get_children():
		array.append(elt)
	return array
	
func get_links()->Array[Link]:
	var array:Array[Link] = []
	for elt:Link in $link_stocker.get_children():
		array.append(elt)
	return array


func _on_button_pressed() -> void:
	_save()
