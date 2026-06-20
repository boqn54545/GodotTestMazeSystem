extends Node2D
class_name baseInteractObject
@export var text:String="Equip";
var press_e_img: Sprite2D; 
var label: Label;
#проверка ако има метадата, за текст на обекта за интерактване 
func _ready() -> void:
	label=get_node("objUi/Label");
	press_e_img=get_node("objUi/pressEImg");
	press_e_img.visible=false;
	if has_meta("text"):
		var meta=get_meta("text");
		if meta!=" ":
			text=get_meta("text");
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func areaEntered()->void:
	label.text=text;
	press_e_img.visible=true;
	pass

func areaExit()->void:
	label.text=" ";
	press_e_img.visible=false;
	pass
	
func interact(player: Node2D)->void:
	pass;

func uiConstuctor(newLabel: Label, newIcon: Sprite2D) -> void:
	label = newLabel
	press_e_img = newIcon
	press_e_img.visible = false
