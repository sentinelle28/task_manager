extends Camera2D

@export var user:User
var last_pos:Vector2

@export_group("movement")
@export var smoothness:float = 0.1
@export var strenght_multiplicator:float = 3
var is_moving:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position = user.get_pos()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_move()
	_zoom()
	
	
func _move()->void:
	"""This functiont take care of the smooth draging movement of the player
	camera
	arg:None
	return: void
	
	"""
	if Input.is_action_pressed("move"):
		if not is_moving:
			last_pos = get_global_mouse_position()
			is_moving = true
		var movement_vector:Vector2 = (get_global_mouse_position() - last_pos)*strenght_multiplicator
		global_position = lerp(global_position,global_position+movement_vector,smoothness)
		last_pos = get_global_mouse_position()
		
	elif Input.is_action_just_released("move"):
		is_moving = false
		

func _zoom()->void:
	"""This function take care of the zoom input
	arg: None
	return: void
	
	
	"""
	if Input.is_action_just_pressed("zoom_down"):
		zoom *= 0.8
		
	if Input.is_action_just_pressed("zoom_up"):
		zoom *= 1.25
	_clamp_zoom()
	
func _clamp_zoom()->void:
	zoom.x = clampf(zoom.x,0.1,5)
	zoom.y = clampf(zoom.y,0.1,5)
