extends Node2D
class_name LevelClass
@export var rounds: Array[round_resource]
@export var player: CharacterBody2D
@export var lane_manager: LaneManager
@export var round_pause: int = 0
func start_waves():
	do_round(0)
	
func do_round(round_idx: int):
	var cur_round = rounds[round_idx]
	for wave in cur_round.waves:
		await get_tree().create_timer(wave.start_delay).timeout
		for enemy in wave.enemies:
			await get_tree().create_timer(enemy.start_delay).timeout
			#spawn stuff here
			var new_enemy = enemy.base.instantiate()
			new_enemy.spawn(enemy.lane, enemy.resource)
			
			await get_tree().create_timer(enemy.end_delay).timeout	
		await get_tree().create_timer(wave.end_delay).timeout
	await get_tree().create_timer(round_pause).timeout
	do_round(round_idx + 1)
