extends Node2D
class_name baseMeleeLogic
@export var damage:int=12;
var weaponImage: Sprite2D;
enum handWeaponStates{InHand,Attacking}
var myState:handWeaponStates=handWeaponStates.InHand;
var hit_box: CollisionShape2D;
var player:CharacterBody2D; 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hit_box=get_node("damage_component/HitBox");
	weaponImage=get_node("Sprite2D");
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if	player:
		global_position=player.global_position;
	
	if myState == handWeaponStates.InHand:
		in_hand_state();
	elif myState==handWeaponStates.Attacking:
		attacking_state();
	pass
	
func attacking_state()->void:
	pass;
	
func in_hand_state()->void:
	self.look_at(get_global_mouse_position());
	
	if Input.is_action_just_pressed("attack"):
		myState=handWeaponStates.Attacking;
		animationLogic();

func animationLogic()->void:
	pass;
	

func switchToInHand()->void:
	hit_box.disabled=true;
	myState=handWeaponStates.InHand;
	
