extends FileDialog

var Path:String
func _ready() -> void:
	current_dir = "C:\\Users"

func _show_with_text(text:String)->void:
	show()
	title = text
	if Filerelated.file_path != null:
		_normal_procedure()
		hide()

func _on_confirmed() -> void:
	_normal_procedure()

func _set_loading()->void:
	file_mode = FileMode.FILE_MODE_OPEN_FILE
	
func _set_saving()->void:
	file_mode = FileMode.FILE_MODE_SAVE_FILE

func _verify_path()->void:
	if ".save" not in get_current_path():
		Path = get_current_path() + ".save"
	else:
		Path = get_current_path()

func _normal_procedure()->void:
	_verify_path()
	Filerelated._set_file_path(Path)

func _on_file_selected(_path: String) -> void:
	_normal_procedure()
