extends Node2D

var array_of_card:Array[CardSave] = []
var array_of_link:Array[LinkSave] = []

@export var card_prefab:PackedScene
var is_queued_for_loading:bool = false
var is_queued_for_saving:bool = false


func _process(_delta: float) -> void:
	_try_new()
	
func _try_new()->void:
	if Input.is_action_just_pressed("new"):
		_init_save()
		_del_board()
	

func _ready() -> void:
	ImportantObject._upload_node($card_stocker,$link_stocker)
	ToolMenu.connect("saving",_init_save)
	ToolMenu.connect("loading",_init_load)
	Filerelated.connect("change_path",_confirmed_save_or_loading)
	GlobalFileDialog.connect("canceled",_cancel_save_or_loading)

func _init_save()->void:
	GlobalFileDialog._show_with_text("Save a file")
	GlobalFileDialog._set_saving()
	is_queued_for_saving = true
	
func _init_load()->void:
	GlobalFileDialog._show_with_text("Load a file")
	GlobalFileDialog._set_loading()
	is_queued_for_loading = true

func _confirmed_save_or_loading()->void:
	if is_queued_for_loading:
		is_queued_for_loading = false
		_load()
	elif is_queued_for_saving:
		is_queued_for_saving = false
		_save()

func _cancel_save_or_loading()->void:
	is_queued_for_loading = false
	is_queued_for_saving = false

func _save()->void:
	var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.WRITE)
	
	array_of_card = get_cards()
	array_of_link = get_links()
	file.store_var(array_of_card,true)
	file.store_var(array_of_link,true)
	
func _load()->void:
	if is_file_valid():
		_del_board()
		var file:FileAccess = FileAccess.open(Filerelated.get_file_path(),FileAccess.READ)
		array_of_card = file.get_var(true)
		array_of_link = file.get_var(true)
		_update_data()
		
func is_file_valid()->bool:
	return FileAccess.file_exists(Filerelated.get_file_path())

func _update_data()->void:
	for card:CardSave in array_of_card:
		var new_card:CardTemplate = card_prefab.instantiate()
		$card_stocker.add_child(new_card)
		new_card.global_position = card.card_pos
		new_card.scale = card.card_scale
		new_card._set_text(card.card_content)
		new_card._set_color(card.color)
		
	
	for link:LinkSave in array_of_link:
		var new_link:Link = Link.new()
		$link_stocker.add_child(new_link)
		new_link.link_1 = $card_stocker.get_child(link.link_1)
		new_link.link_2 = $card_stocker.get_child(link.link_2)
		new_link.current_color = link.color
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
		new_card_save.color = elt.get_color()
		array.append(new_card_save)
	return array
	
func get_links()->Array[LinkSave]:
	var array:Array[LinkSave] = []
	for elt:Link in $link_stocker.get_children():
		var new_link_save:LinkSave = LinkSave.new()
		new_link_save.link_1 = elt.link_1.get_index()
		new_link_save.link_2 = elt.link_2.get_index()
		new_link_save.color = elt.current_color
		array.append(new_link_save)
	return array



func _del_board()->void:
	if $card_stocker.get_child_count() > 0:
		for child:CardTemplate in $card_stocker.get_children():
			$card_stocker.remove_child(child)
	
	if $link_stocker.get_child_count() > 0:
		for child:Link in $link_stocker.get_children():
			$link_stocker.remove_child(child)
