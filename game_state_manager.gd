extends Node
var a=1;
enum gameStates{Paused,Gameplay}
var currentState:gameStates=gameStates.Gameplay;
var canPause:bool=true;
# Called when the node enters the scene tree for the first time.

func switchStates(newState:gameStates)->void:
	if currentState == newState:
		return
	currentState=newState;
	pass
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pass # Replace with function body.

	#while !canPause:
	#	continiue;
	#switchStates(gameStates.Pause)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	a+=1;


	if currentState==gameStates.Paused:
		get_tree().paused=true;
	elif currentState==gameStates.Gameplay:
		get_tree().paused=false;
	pass
