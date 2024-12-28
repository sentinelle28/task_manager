extends Node


var link_stocker:Node2D
var card_stocker:Node2D

func _upload_node(card_stock:Node2D,link_stock:Node2D)->void:
	_update_card_stocker(card_stock)
	_update_link_stocker(link_stock)

func _update_card_stocker(node:Node2D)->void:
	card_stocker = node

func _update_link_stocker(node:Node2D)->void:
	link_stocker = node
	DelLink._upload_link_stocker(node)

func get_card_stocker()->Node2D:
	return card_stocker

func get_link_stocker()->Node2D:
	return link_stocker
