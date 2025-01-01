extends Node
@warning_ignore("unused_signal")
signal change_path
var file_path:String

func is_path_valid()->bool:
	if file_path == "":
		return false
	return FileAccess.file_exists(file_path)


func _set_file_path(value:String)->void:
	file_path = value
	emit_signal("change_path")
	
func get_file_path()->String:
	return file_path

func _reset()->void:
	file_path = ""
		
