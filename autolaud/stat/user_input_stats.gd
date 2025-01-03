extends Node

var smoothness:float = 0.1
var strenght_multiplicator:float = 3
var is_scroll_lock:bool = false

func get_strenght_mult()->float:
	return strenght_multiplicator
	
func get_smoothness()->float:
	return smoothness

func _set_scroll_lock(value:bool)->void:
	is_scroll_lock = value
	
func get_scroll_lock()->bool:
	return is_scroll_lock
