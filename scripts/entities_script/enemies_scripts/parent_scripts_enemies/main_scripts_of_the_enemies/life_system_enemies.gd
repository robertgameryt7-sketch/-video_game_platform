extends Node2D
class_name LifeSystemEnemies

signal the_enemy_just_lost_all_his_lives()

@export var life_of_the_enemy: int 

func _process(_delta: float) -> void:
	logic_of_how_many_lives_does_the_enemy_have()

func logic_of_how_many_lives_does_the_enemy_have() -> void:
	if life_of_the_enemy <= 0:
		emit_signal("the_enemy_just_lost_all_his_lives")

func reduction_of_enemy_lives(current_life_of_the_enemy, amount_of_life_taken: int):
	current_life_of_the_enemy -= amount_of_life_taken
	return current_life_of_the_enemy

func logic_of_reducing_lives(amount_of_life_taken: int) -> void:
	life_of_the_enemy = reduction_of_enemy_lives(life_of_the_enemy, amount_of_life_taken)
