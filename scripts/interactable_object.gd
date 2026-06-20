extends baseInteractObject
class_name interactableItem
# Изпползва се за избиране на айтъм 
@export var currentItem:globalPlayerItem.Weapons;

@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	super()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if	currentItem == globalPlayerItem.currentSelectedWeapon:
		sprite_2d.modulate = Color(0.241, 0.241, 0.241, 1.0)
	else:
		sprite_2d.modulate = Color(1, 1, 1, 1)
	pass
func interact(player: Node2D)->void:
	globalPlayerItem.currentSelectedWeapon=currentItem;
	globalPlayerItem.switchWeapon.emit();
