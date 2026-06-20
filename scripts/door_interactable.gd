extends baseInteractObject


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super();

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func interact(Node2D)->void:
	get_tree().call_deferred("change_scene_to_file", "res://scenes/RandomGArena.tscn");
	pass
