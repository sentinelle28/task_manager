extends Node2D

class_name CardTemplate
func get_anchor()->Vector2:
	return $card_body/ref.global_position
	
func get_middle()->Vector2:
	return $card_body/middle.global_position
