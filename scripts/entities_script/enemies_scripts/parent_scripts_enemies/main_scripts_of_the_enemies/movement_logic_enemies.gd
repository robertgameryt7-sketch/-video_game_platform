extends Node2D
class_name MovementLogicEnemies

@warning_ignore("unused_signal")
signal send_enemy_target_movement(movement_of_the_enemy_to_entity: Vector2)
@warning_ignore("unused_signal")
signal the_enemy_just_moved()


@onready var parent_script_enemy: CharacterBody2D = $"../../.."

# Recuerda definir la variable de velocidad del enemigo.
# Dependiendo de las capacidades las cuales tenga el enemigo va a poder moverse mas rapido o mas lento.
# Si no se asigna ningún valor a esta variable el enemigo simplemente no se va a mover.

@export var speed_of_the_enemy: float 

var target_entity: CharacterBody2D = null

func  obtain_the_objective_position_of_the_entity(registered_entity: CharacterBody2D) -> void:
	target_entity = registered_entity

func clean_the_target_of_the_entity_data() -> void:
	target_entity = null

func perform_enemy_movement_towards_the_player() -> void:
	if target_entity != null and is_instance_valid(target_entity):
		pass
