extends FileDialog

var Path:String
func _ready() -> void:
	current_dir = "C:\\Users"

func _show_with_text(text:String)->void:
	UserInputStats._set_scroll_lock(true)
	show()
	title = text
	if Filerelated.is_path_valid():
		_normal_procedure()
		hide()

func _on_confirmed() -> void:
	_normal_procedure()

func _set_loading()->void:
	file_mode = FileMode.FILE_MODE_OPEN_FILE
	
func _set_saving()->void:
	file_mode = FileMode.FILE_MODE_SAVE_FILE

func _verify_path()->void:
	if ".stms" not in get_current_path():
		Path = get_current_path() + ".stms"
	else:
		Path = get_current_path()

func _normal_procedure()->void:
	_verify_path()
	Filerelated._set_file_path(Path)
	UserInputStats._set_scroll_lock(false)

func _on_file_selected(_path: String) -> void:
	_normal_procedure()
