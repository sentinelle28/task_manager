extends Node2D

@export var card_prefab:PackedScene = preload("res://component/card/card_template/card_template.tscn")


var cards:Array[CardTemplate] = []
var is_waiting_for_card:bool = false
var is_waiting_to_place_card:bool = false

func _ready() -> void:
	CardSelector.connect("card_selected",_add_link_anchor)
	ToolMenu.connect("change_tool",_change_tool)
	
func _change_tool()->void:
	if ToolMenu.get_current_tool() == 4:
		_create_link()
	elif ToolMenu.get_current_tool() == 5:
		_queue_card()
	
func _queue_card()->void:
	is_waiting_to_place_card = true

func _create_card()->void:
	var new_child:CardTemplate = card_prefab.instantiate()
	new_child.global_position = get_global_mouse_position()
	ImportantObject.get_card_stocker().add_child(new_child)
	is_waiting_to_place_card = false

func _create_link()->void:
	is_waiting_for_card = true

func _add_link_anchor(card:CardTemplate)->void:
	if is_waiting_for_card:
		if len(cards) != 2 and not card in cards:
			cards.append(card)
			PrelinkShower._custom_show()
			if len(cards) == 2:
				_add_link()
				PrelinkShower._reset()
				ToolMenu._end_tool_procedure()

func _add_link()->void:
	var new_link:Link = Link.new()
	new_link._set_links(cards[0],cards[1])
	new_link._set_color(ToolMenu.get_current_color())
	ImportantObject.get_link_stocker().add_child(new_link)
	is_waiting_for_card = false
	cards.clear()

func _reset()->void:
	is_waiting_for_card = false
	is_waiting_to_place_card = false
	cards.clear()
	PrelinkShower._reset()

func _process(_delta: float) -> void:
	if is_waiting_to_place_card:
		if Input.is_action_just_pressed("select") and not ToolMenu.is_interfering():
			_create_card()
			ToolMenu._end_tool_procedure()
