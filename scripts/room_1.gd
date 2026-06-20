extends Node2D


@onready var solid_map_layer: TileMapLayer;
@onready var tile_map_layer: TileMapLayer;


const LeftDoorPos:Vector2i=Vector2i(0,4);
const RightDoorPos:Vector2i=Vector2i(14,4);
const UpDoorPos:Vector2i=Vector2i(7,0);
const DownDoorPos:Vector2i=Vector2i(7,8);

@export var hasLeftDoor:bool=false;
@export var hasRightDoor:bool=false;
@export var hasUpDoor:bool=false;
@export var hasDownDoor:bool=false;
var doorTile:=0;
func _ready() -> void:
	
	solid_map_layer=get_node("solidMapLayer");
	tile_map_layer=get_node("TileMapLayer");
	changeAllDoors();
	
	pass # Replace with function body.
	
	
func changeTileToSolid(cellPos)->void:
	solid_map_layer.set_cell(cellPos,0,Vector2i(2,0),0);
	
func changeTileToPassable(cellPos)->void:
	tile_map_layer.set_cell(cellPos,0,Vector2i(0,0),0);
	pass
	
func changeDoor(hasDoor: bool, pos: Vector2) -> void:
	if hasDoor: 
		changeTileToPassable(pos)
	else:
		changeTileToSolid(pos)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func changeAllDoors()->void:
	changeDoor(hasLeftDoor,LeftDoorPos);
	changeDoor(hasRightDoor,RightDoorPos);
	changeDoor(hasUpDoor,UpDoorPos);
	changeDoor(hasDownDoor,DownDoorPos);
	
func _process(delta: float) -> void:
	pass
