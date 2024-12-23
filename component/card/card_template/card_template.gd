extends Node2D

class_name CardTemplate

var is_mouse_in:bool = false
func get_anchor()->Vector2:
	return $card_body/ref.global_position
	
func get_middle()->Vector2:
	return $card_body/middle.global_position

func _process(_delta: float) -> void:
	_inspect()
	
func _inspect()->void:
	if Input.is_action_just_pressed("select") and is_mouse_in:
		CardToolManager._inspect_card(self)
		


func _on_card_body_mouse_entered() -> void:
	is_mouse_in = true


func _on_card_body_mouse_exited() -> void:
	is_mouse_in = false
