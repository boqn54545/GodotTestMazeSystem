extends Control
@onready var label: Label = $HBoxContainer/Label
@onready var texture_rect: TextureRect = $HBoxContainer/PanelContainer/MarginContainer/TextureRect
@export var textures: Array[Texture2D] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	globalPlayerItem.switchWeapon.connect(switchUiBasedOnWeapon);#свързваме я за евента 
	switchUiBasedOnWeapon();
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func switchUiBasedOnWeapon()->void:
	switchImage();
	changeTextBasedOnWeapon();
	
func switchImage()->void:
	texture_rect.texture=textures[globalPlayerItem.currentSelectedWeapon];

func changeTextBasedOnWeapon()->void:
	match globalPlayerItem.currentSelectedWeapon:
		0:label.text="Sword"
		1:label.text="Spear"
		2:label.text="Hand"
