extends Node2D

@export var player:CharacterBody2D;
@export var weapons:Array[PackedScene];
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	var weapon = weapons[globalPlayerItem.currentSelectedWeapon].instantiate();
	player.add_child(weapon)
	weapon.player=player;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
