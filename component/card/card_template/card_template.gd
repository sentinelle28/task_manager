extends Node2D

class_name CardTemplate
var is_mouse_in:bool = false
@export var text:String

func _ready() -> void:
	CardSelector.connect("card_selected",_update_card_state)

func _update_card_state(card:CardTemplate)->void:
	if $card_body.is_off():
		if card != self:
			_set_edit_property(false)

func _set_color(color:Color)->void:
	$card_body._set_color(color)
	
func get_color()->Color:
	return $card_body.get_color()

func get_anchor()->Vector2:
	return $card_body/ref.global_position
	
func get_middle()->Vector2:
	return $card_body/middle.global_position

func _process(_delta: float) -> void:
	_inspect()
	text = get_text()
	
func _inspect()->void:
	if Input.is_action_just_pressed("select") and is_mouse_in:
		CardSelector._upload_new_card(self)
		
func get_text()->String:
	return $card_body.get_text()
	
func _set_text(new_text:String)->void:
	$card_body._exit_save_state(new_text)

func _on_card_body_mouse_entered() -> void:
	is_mouse_in = true

func _on_card_body_mouse_exited() -> void:
	is_mouse_in = false

func _set_edit_property(value:bool)->void:
	$card_body._change_edit(value)

func _set_c_scale(new_scale:Vector2)->void:
	scale = new_scale
	$card_body._update_text_size()
