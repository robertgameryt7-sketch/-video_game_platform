extends Node2D

@onready var detection_logic_enemies: Node2D = %DetectionLogicEnemies

var the_enemy_can_launch_attacks: bool = false

func _ready() -> void:
	detection_logic_enemies.connect("an_entity_has_just_been_registered", launching_drone_attacks_against_the_entity)

func launching_drone_attacks_against_the_entity(_registered_entity: CharacterBody2D) -> void:
	pass

func the_enemy_can_launch_an_attack() -> void:
	pass 
