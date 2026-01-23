extends Node2D
class_name LevelClass
@export var events: Array[event_resource]
@export var player: CharacterBody2D
@export var lane_manager: LaneManager
func start_waves():
	for event in events:
		await get_tree().create_timer(event.start_delay).timeout
		match event.event_type:
			Constants.EventTypes.WAVE:
				for enemy in event.wave.enemies:
					await get_tree().create_timer(enemy.start_delay).timeout
					#spawn stuff here
					var new_enemy = Loader.ENEMY_DICT[enemy.id].instantiate()
					new_enemy.spawn(enemy.lane, lane_manager)
					add_child(new_enemy)
					await get_tree().create_timer(enemy.end_delay).timeout	
				await get_tree().create_timer(event.wave.end_delay).timeout
		await get_tree().create_timer(event.end_delay).timeout	
func _ready():
	start_waves()
