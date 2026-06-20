extends CharacterBody2D



const speed = 300.0
var dir;

func _ready() -> void:

	pass
func _physics_process(delta: float) -> void:
	# Add the gravity.
	dir=Input.get_vector("move_left","move_right","move_up","move_down");
	velocity=dir*speed;
	move_and_slide()
