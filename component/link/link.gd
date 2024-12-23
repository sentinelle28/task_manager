extends Node2D

class_name Link
@export var link_1:CardTemplate
@export var link_2:CardTemplate

func set_links(link1:CardTemplate,link2:CardTemplate)->void:
	link_1 = link1
	link_2 = link2

func _draw() -> void:
	draw_line(link_1.get_middle(),link_2.get_middle(),Color.BLUE,5,true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	queue_redraw()
	
func get_middle_point()->Vector2:
	return (link_1.global_position+link_2.global_position)/2
