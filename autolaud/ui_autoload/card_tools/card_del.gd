extends Control

var inspected_card:CardTemplate
var is_selected:bool = false

func _ready() -> void:
	ToolMenu.connect("change_tool",_change_tool)
	CardSelector.connect("card_selected",_select_card)
	hide()

func _change_tool()->void:
	hide()
	is_selected = ToolMenu.get_current_tool() == 7
	
func _select_card(card:CardTemplate)->void:
	if is_selected:
		inspected_card = card
		visible = inspected_card!=null
		if visible:
			global_position = inspected_card.get_anchor()


func _on_button_pressed() -> void:
	if visible:
		_verify_link()
		hide()
		CardSelector._del_card()
		ToolMenu._end_tool_procedure()


func _verify_link()->void:
	for link:Link in ImportantObject.get_link_stocker().get_children():
		if link.link_1 == inspected_card or link.link_2 == inspected_card:
			ImportantObject.get_link_stocker().remove_child(link)
