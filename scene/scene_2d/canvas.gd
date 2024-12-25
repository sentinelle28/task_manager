extends Node2D

var array_of_card:Array[CardSave] = []
var array_of_link:Array[LinkSave] = []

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
	for card:CardSave in array_of_card:
		var new_card:CardTemplate = card_prefab.instantiate()
		new_card.global_position = card.card_pos
		new_card.scale = card.new_card_scale
		new_card._set_text(card.new_card_content)
		$card_stocker.add_child(new_card)
	
	for link:LinkSave in array_of_link:
		var new_link:Link = link.duplicate()
		new_link.link_1 = $card_stocker.get_child(link.link_1)
		new_link.link_2 = $card_stocker.get_child(link.link_2)
		$card_stocker.add_child(new_link)
	array_of_card.clear()
	array_of_link.clear()

func get_cards()->Array[CardSave]:
	var array:Array[CardSave] = []
	for elt:CardTemplate in $card_stocker.get_children():
		var new_card_save:CardSave = CardSave.new()
		new_card_save.card_content = elt.get_text()
		new_card_save.id = elt.get_index()
		new_card_save.card_scale = elt.scale
		new_card_save.card_pos = elt.global_position
		array.append(new_card_save)
	return array
	
func get_links()->Array[LinkSave]:
	var array:Array[LinkSave] = []
	for elt:Link in $link_stocker.get_children():
		var new_link_save:LinkSave = LinkSave.new()
		new_link_save.link_1 = elt.link_1.get_index()
		new_link_save.link_2 = elt.link_2.get_index()
		array.append(new_link_save)
	return array


func _on_button_pressed() -> void:
	_save()
