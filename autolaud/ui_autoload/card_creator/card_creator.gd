extends Panel

@export var card_prefab:PackedScene
@export var link_prefab:PackedScene
@export var card_stocker:Node2D
@export var link_stocker:Node2D
func _update_card_stocker(node:Node2D)->void:
	card_stocker = node

func _update_link_stocker(node:Node2D)->void:
	link_stocker = node


func _activate()->void:
	show()
	global_position = get_global_mouse_position()
	
func _process(_delta: float) -> void:
	_creation_input()
	
func _creation_input()->void:
	if Input.is_action_just_pressed("create"):
		_activate()
	


func _on_card_button_pressed() -> void:
	var new_child:CardTemplate = card_prefab.instantiate()
	new_child.global_position = get_global_mouse_position()
	card_stocker.add_child(new_child)
	hide()


func _on_link_pressed() -> void:
	pass # Replace with function body.
