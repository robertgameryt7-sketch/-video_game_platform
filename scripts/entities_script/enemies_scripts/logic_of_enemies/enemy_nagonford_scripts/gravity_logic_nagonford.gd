extends Node2D

@warning_ignore("unused_signal")
signal send_enemy_gravity_logic_data(applied_gravity: Vector2)

@onready var parent_script_nagonford: CharacterBody2D = $"../../.."
@onready var enemy_data: CharacterBody2D = $"../../.."

@export var gravity: float = 7887.0

#func obtain_the_enemy_primary_data(enemy_structure_body: CharacterBody2D) -> void:
	#enemy_data = enemy_structure_body

func _process(delta: float) -> void:
	to_perform_the_enemy_gravity_logic(delta)

func to_perform_the_enemy_gravity_logic(delta):
	if enemy_data != null:
		if not enemy_data.is_on_floor():
			enemy_data.velocity.y += gravity * delta 
		else:
			enemy_data.velocity.y = 0.0
