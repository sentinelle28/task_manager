extends Area2D

class_name User

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_update_pos()

func _update_pos()->void:
	global_position = get_global_mouse_position()


func get_pos()->Vector2:
	return global_position
