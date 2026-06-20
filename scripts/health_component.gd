extends Node2D

const maxHealth:int=100;
var health:int;
signal onHit(damage);
signal onDeath;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health=maxHealth;
	pass # Replace with function body.


func takeDamage(damage:int)->void:
	health-=damage;
	onHit.emit(damage);
	print("hit");
	if health<=0:
		onDeath.emit();
		print("death");
		
	
