extends Node2D

@export var card_prefab:PackedScene
@export var link_prefab:PackedScene
@export var card_stocker:Node2D
@export var link_stocker:Node2D

var cards:Array[CardTemplate] = []

func _update_card_stocker(node:Node2D)->void:
	card_stocker = node

func _update_link_stocker(node:Node2D)->void:
	link_stocker = node

	
func _create_card()->void:
	var new_child:CardTemplate = card_prefab.instantiate()
	new_child.global_position = get_global_mouse_position()
	card_stocker.add_child(new_child)

func _create_link()->void:
	CardToolManager.is_selecting_two_card = true

func _add_link_anchor(card:CardTemplate)->void:
	if len(cards) != 2 and not card in cards:
		cards.append(card)
		if len(cards) == 2:
			_add_link()

func _add_link()->void:
	var new_link:Link = link_prefab.instantiate()
	new_link.set_links(cards[0],cards[1])
	link_stocker.add_child(new_link)
	CardToolManager.is_selecting_two_card = false
	cards.clear()

func _reset()->void:
	CardToolManager.is_selecting_two_card = false
	cards.clear()
