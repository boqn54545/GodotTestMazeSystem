extends baseMeleeLogic
@export var attackSpeed:float=0.15;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta);
	
func attacking_state()->void:
	#празно за да не се случва нищо докато се случва анимацията
	pass;
	
func animationLogic()->void:
		var attackAnimTween=create_tween();
		var startRot=rotation;
		attackAnimTween.tween_property(self, "rotation", startRot+deg_to_rad(30), attackSpeed);
		hit_box.disabled=false;
		attackAnimTween.tween_callback(func():
			secondPartOfAttack(startRot);
		)
func secondPartOfAttack(startRot)->void:
	hit_box.disabled=true;
	var attackAnimTween=create_tween();
	attackAnimTween.tween_property(self, "rotation", startRot, attackSpeed);
	attackAnimTween.tween_callback(switchToInHand);


	
	
