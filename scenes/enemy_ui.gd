extends Node2D

var healthComponent;
@onready var healthProgressBar: TextureProgressBar = $TextureProgressBar
@onready var entitySprite: Sprite2D;
var originalDamageTextPosition:Vector2;
@export var damageTextColor:Color;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthComponent=get_parent().get_node("HealthComponent");
	healthComponent.onHit.connect(changeEntityUI);
	healthProgressBar.value=healthComponent.maxHealth;
	entitySprite = get_first_in_group_from_parent("EntitySprite", get_parent())

	
	pass # Replace with function body.

#фунция която ни връща пътвото дете от група на раодител
func get_first_in_group_from_parent(group_name: String, parent_node: Node) -> Node:
	for child in parent_node.get_children():
		if child.is_in_group(group_name):
			return child
	return null


func changeEntityUI(damage)->void:
	
	healthProgressBar.value=healthComponent.health;
	
	var newDamageText=Label.new();
	if newDamageText:
		add_child(newDamageText)
		newDamageText.modulate=damageTextColor;
		newDamageText.text=str(damage);
		newDamageText.position=position;
		newDamageText.position.y-=entitySprite.texture.get_height()/2;
		newDamageText.position.x-=5
	

	
	var textTween=create_tween();
	
	var tarPosY=newDamageText.position.y-entitySprite.texture.get_height()/6;
	var targetPos=Vector2(newDamageText.position.x,tarPosY);
	textTween.tween_property(newDamageText,"position",targetPos,0.1);
	textTween.tween_callback(func():fadeDamageText(newDamageText))
	
	
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func fadeDamageText(newDamageText)->void:
	#спираме сегашната анимация
	var textTween=create_tween();

	textTween.tween_property(newDamageText, "modulate:a", 0.0, 0.5);

	
	
	pass
func _process(delta: float) -> void:
	pass
