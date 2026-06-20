extends Node2D

@onready var ray_cast_2d: RayCast2D = $"../RayCast2D"

var raycastDistance:int=130;
var dir:Vector2;
var lastMoveDir:Vector2 = Vector2.ZERO;
var tileSize=32;
var isMoving:bool=false;
var physics_ready :bool= false;
enum state {Moving, Idle}

var myState:state = state.Idle;
func _ready() -> void:
	ray_cast_2d.enabled = true
	ray_cast_2d.force_raycast_update()
	pass # Replace with function body.
func idleState(delta: float)->void:
	if Input.is_action_pressed("move_down"): 
		dir=Vector2(0,1);
	elif Input.is_action_pressed("move_up"): 
		dir=Vector2(0,-1)
	elif Input.is_action_pressed("move_left"): 
		dir=Vector2(-1,0)
	elif Input.is_action_pressed("move_right"): 
		dir=Vector2(1,0)
	else:
		dir=Vector2.ZERO;
	#position+=dir*tileSize;
	if dir!=Vector2.ZERO:
		lastMoveDir=dir;
		
		
	ray_cast_2d.target_position = lastMoveDir * raycastDistance;
	ray_cast_2d.force_raycast_update()#за пресмятане на рейкаст този кадър, не миналия

	if dir!=Vector2.ZERO and !ray_cast_2d.is_colliding():
		isMoving=true;#позволява движение за movingState-a в който влизаме
		myState=state.Moving
	pass
	
func movingState(delta: float)->void:
	if isMoving:
		gameStateManager.canPause=false;
		isMoving=false;#само веднъж се извършва движението
		var moveTween=create_tween();
		var target_pos = get_parent().global_position + dir * tileSize
		moveTween.tween_property(get_parent(), "global_position", target_pos, 0.2)
		moveTween.tween_callback(setIdleState)#когато свърши мърдането връщаме на idle
	pass
	
func setIdleState()->void:
	gameStateManager.canPause=true;
	myState=state.Idle;
	
func _physics_process(delta: float) -> void:
	#Понеже първия фрейм може да се минава през стени ако не е минал първия фрейм
	#задаваме bool че физиките са готови и прескачаме първия фрейм,втория фрейм вече са готови
	#не влизаме повече в проверката
	if not physics_ready:
		physics_ready = true
		return
		
	if myState==state.Moving:
		movingState(delta);
	elif myState==state.Idle:
		idleState(delta);
	
