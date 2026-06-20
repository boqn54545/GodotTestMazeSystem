extends Area2D

var damageAreaOwner;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_character_root(node: Node) -> Node:
	while node:
		if node is CharacterBody2D:
			return node
		node = node.get_parent()
	return null
	
func _on_area_entered(area: Area2D) -> void:
	print("f")
	if area.name=="HurtBox":
			var par=area.get_parent();

			#проверка дали ударения hurtBox е на родителя
			print(par.name + " "+ get_parent().name)
			if par==get_parent().get_parent() || par==get_parent():
				return;
			par.get_node("HealthComponent").takeDamage(get_parent().damage);
		
	pass # Replace with function body.
