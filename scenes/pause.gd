extends Control

@onready var panel: Panel = $Panel

# Called when the node enters the scene tree for the first time.
var waitToSwitchDone:bool=false;
func _ready() -> void:
	panel.visible=false;
	pass # Replace with function body.

func fromGameplayToPause()->void:
	panel.visible=true;
	gameStateManager.switchStates(gameStateManager.gameStates.Paused);
	
func waitToSwitchToPause()->void:
	if  waitToSwitchDone: 
		return;
	waitToSwitchDone=true;
	while !gameStateManager.canPause:
		await get_tree().process_frame  # изчаква следващия frame като continiue? заменител за този случай
	fromGameplayToPause();
	waitToSwitchDone=false;
	
func _input(event: InputEvent) -> void:
	

	if event.is_action_pressed("pause"):
		
		if gameStateManager.currentState == gameStateManager.gameStates.Gameplay:
			if !gameStateManager.canPause:
				waitToSwitchToPause();
				return
			fromGameplayToPause();
			
		elif gameStateManager.currentState == gameStateManager.gameStates.Paused:
			panel.visible=false;
			gameStateManager.switchStates(gameStateManager.gameStates.Gameplay);
		pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
 
