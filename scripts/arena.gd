extends Node2D
@export var room:PackedScene;

var visited := {}
var maxRoomSize:int=7;
var currentRoomSize:int = 1;
var stack:Array[Vector2] = []
var keptPositions:Array[Vector2] = []
var Room_Width:int=480;
var Room_Height:int=288;
signal doneGenerating;
@onready var solid_map_layer: TileMapLayer = $solidMapLayer
@onready var tile_map_layer: TileMapLayer = $TileMapLayer

func _ready() -> void:
	visited[Vector2(0,0)]=true;
	keptPositions.push_back(Vector2(0,0))
	stack.push_back(Vector2(0,0))
	
	await self.doneGenerating #спира тук докато не се случи сигнала
	initializeRooms();
	pass # Replace with function body.
	
var dirs:Array[Vector2]=[Vector2(1,0),Vector2(-1,0),Vector2(0,1),Vector2(0,-1)];

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currentRoomSize<maxRoomSize and !stack.is_empty():
		var curr=stack.pop_back();
		dirs.shuffle();
		for dir in dirs:
			var neighbor=curr+dir;
			if not visited.get(neighbor, false):
				stack.push_back(neighbor);
				visited[neighbor]=true;
				currentRoomSize+=1;
				keptPositions.push_back(neighbor);
				break;
	else:
		doneGenerating.emit();
		set_process(false)
		

#Проверява какви съседи има сегашната стая и съобщава на стаята какво даправи
func initializeDoors(newRoom,currentPos)->void:
	var curr=keptPositions[currentPos];
	for dir in dirs:
		var neighbor = curr + dir
		if visited.has(neighbor):
			if dir == Vector2(1,0):
				newRoom.hasRightDoor = true
			elif dir == Vector2(-1,0):
				newRoom.hasLeftDoor = true
			elif dir == Vector2(0,-1):
				newRoom.hasUpDoor = true
			elif dir == Vector2(0,1):
				newRoom.hasDownDoor = true
			pass
		pass
		
func initializeRooms()->void:
	for i in keptPositions.size():
		var newRoom=room.instantiate();
		newRoom.position.x=keptPositions[i].x*Room_Width;
		newRoom.position.y=keptPositions[i].y*Room_Height;
		initializeDoors(newRoom,i);
		add_child(newRoom)
		newRoom.changeAllDoors();
		
		
		print(newRoom.position)
	pass
