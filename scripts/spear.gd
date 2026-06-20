extends Node2D
const constDmg=10;
const constSpeed=200;
var damage;
var speed;
var dir:Vector2=Vector2.RIGHT;
@onready var hit_box: CollisionShape2D;

enum spearStates{inPlayer,Moving,Grounded}
var currentState:spearStates=spearStates.inPlayer;
var movingTimer: Timer;
var groundedTimer: Timer;

var player:CharacterBody2D;
var texture_progress_bar: TextureProgressBar;
var spear_image: Sprite2D;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	damage=constDmg;
	speed=constSpeed;
	hit_box=get_node("damage_component/HitBox")
	hit_box.disabled=true;
	movingTimer=get_node("Timer");
	groundedTimer=get_node("Timer2");
	texture_progress_bar=get_node("TextureProgressBar");
	spear_image=get_node("spearImage");
	pass # Replace with function body.

func switchState(state:spearStates)->void:
	currentState=state;
	
	
func moving_state(delta: float)->void:
	position+=dir*speed*delta;
	
#moving timer време за което се движи копието - Oneshot
func _on_timer_timeout() -> void:
	print("From moving to grounded")
	#При изтичане на movingTimer се активира GroundedState 
	#Сменяме стейта и започваме таймера
	switchState(spearStates.Grounded)
	groundedTimer.start();
	hit_box.disabled=true;
	
#grounded timer време за което e на земята копието - Oneshot
func grounded_timer_timeout() -> void:
	switchState(spearStates.inPlayer);
	pass # Replace with function body.
	
func in_player_state(delta: float)->void:
	#връщаме spear като дете на играча 
	set_as_top_level(false);
	if player:
		global_position=player.global_position;
	
	#Правим прогрес бара видим и караме снимката да гледа към мишката като слагаме посока dir
	#към мишката
	texture_progress_bar.visible=true;
	spear_image.look_at(get_global_mouse_position());
	spear_image.rotation_degrees=wrap(spear_image.rotation_degrees,0,360);
	var angle_rad = deg_to_rad(spear_image.rotation_degrees)
	dir = Vector2(cos(angle_rad), sin(angle_rad))
	
	
	#При задържнане на мишката пълним progressBar
	if Input.is_action_pressed("attack"):
		texture_progress_bar.value+=delta*200;
		
	#След пускане на мишката текстурата на бара вече не е видима
	#демижа и скороста се смятат като се има впредвид прогреса от бара
	#бара го нулираме
	#Сменяме стейта и започваме таймера на стейта
	if Input.is_action_just_released("attack"):
		texture_progress_bar.visible=false;
		if texture_progress_bar.value==100:
			damage=constDmg+texture_progress_bar.value/5;
		else:
			damage=constDmg+texture_progress_bar.value/10;
		speed=constSpeed+texture_progress_bar.value*3;
		movingTimer.wait_time=texture_progress_bar.value/50;
		texture_progress_bar.value=1;
		
		#игнорира позицята на родителя, за да може да се движи свободно,
		#но първо я слагаме на позицията на родителя за да започне движение от там
		set_as_top_level(true);
		if player:
				global_position=player.global_position;
				
		#Сменяме стейта на движение и започваме таймера за който да се движи
		switchState(spearStates.Moving);
		movingTimer.start();
		hit_box.disabled=false;
		
		
	pass
	
	
func _process(delta: float) -> void:
	hit_box.rotation=spear_image.rotation;
	if currentState==spearStates.Moving:
		moving_state(delta);
	elif currentState==spearStates.Grounded:
		#използва се за да е на земята оръжието без да се случва нищо
		#нулираме посоката от движението
		dir=Vector2.ZERO;
		
	elif currentState==spearStates.inPlayer:
		in_player_state(delta);
		
		pass
	pass
	
	
	
