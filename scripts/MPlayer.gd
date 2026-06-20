extends Sprite2D


# Called when the node enters the scene tree for the first time.
#Играча държи скрипт за колизиите 

var inArea:bool = false;
var myArea: Area2D = null;
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta: float) -> void:
	#Проверява ако колизията  в която сме има фунцкия interact и ако има я викаме като подаваме
	#себеси - Играча като обект 
	if inArea and myArea:#aко съм в колизията и имам връзка към колизията на обекта
		if myArea.get_parent().has_method("interact") and Input.is_action_just_pressed("interact"):
			myArea.get_parent().interact(self);
	pass


#Ako има фунцкия за влизане в колизия я викаме, ако искаме да се случи нещо при влизане
func _on_area_2d_area_entered(area: Area2D) -> void:
	#ако родителя на колизията има фунцкия за влизане я изпълняваме
	#В случая interactable object Има фунцкия areaEntered която показва ui
	if area.get_parent().has_method("areaEntered"):
		area.get_parent().areaEntered();
	myArea=area;
	inArea=true;
	pass # Replace with function body.


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_parent().has_method("areaExit"):
		area.get_parent().areaExit();
	inArea=false;
	myArea=null;
	pass # Replace with function body.
