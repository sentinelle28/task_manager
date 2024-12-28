extends Node2D

var array_of_card:Array[CardSave] = []
var array_of_link:Array[LinkSave] = []

@export var card_prefab:PackedScene


	

func _ready() -> void:
	CardCreator._update_card_stocker($card_stocker)
	CardCreator._update_link_stocker($link_stocker)
	DelLink._upload_link_stocker($link_stocker)


func _save()->void:
	var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.WRITE)
	array_of_card = get_cards()
	array_of_link = get_links()
	file.store_var(array_of_card,true)
	file.store_var(array_of_link,true)
	
func _load()->void:
	if FileAccess.file_exists(Filerelated.get_file_path()):
		_del_board()
		var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.READ)
		array_of_card = file.get_var(true)
		array_of_link = file.get_var(true)
		_update_data()
		

func _update_data()->void:
	for card:CardSave in array_of_card:
		var new_card:CardTemplate = card_prefab.instantiate()
		$card_stocker.add_child(new_card)
		new_card.global_position = card.card_pos
		new_card.scale = card.card_scale
		new_card._set_text(card.card_content)
		
	
	for link:LinkSave in array_of_link:
		var new_link:Link = Link.new()
		$link_stocker.add_child(new_link)
		new_link.link_1 = $card_stocker.get_child(link.link_1)
		new_link.link_2 = $card_stocker.get_child(link.link_2)
	array_of_card.clear()
	array_of_link.clear()

func get_cards()->Array[CardSave]:
	var array:Array[CardSave] = []
	for elt:CardTemplate in $card_stocker.get_children():
		var new_card_save:CardSave = CardSave.new()
		new_card_save.card_content = elt.get_text()
		new_card_save.id = elt.get_index()
		new_card_save.card_scale = Vector2(elt.scale)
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


func _on_button_2_pressed() -> void:
	_load()

func _del_board()->void:
	
	if $card_stocker.get_child_count() > 0:
		for child:CardTemplate in $card_stocker.get_children():
			$card_stocker.remove_child(child)
	
	if $link_stocker.get_child_count() > 0:
		for child:Link in $link_stocker.get_children():
			$link_stocker.remove_child(child)
