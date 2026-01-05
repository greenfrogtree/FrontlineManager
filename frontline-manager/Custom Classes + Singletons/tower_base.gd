extends StaticBody2D
class_name TowerBase

@export var max_health: int
@export var max_stamina: int
@export var cooldown_length: int
@export var sprite: Texture2D
@export var tower_type: Constants.Towers
@export var health_bar: ProgressBar
#@export var hurt_box: Area2D Currently unecessary? Not sure, we'll see if we need separate hurtbox besides base StaticBody
#Add something here for animations
var health: int
var stamina: int

func _ready():
	health = max_health
	stamina = max_stamina
	health_bar.max_value = max_health
	health_bar.value = health
	
func damage(damage_info: AttackInfo):
	health -= damage_info.damage
	health_bar.value = health
