extends DamageReceivedLogicEnemies

signal warning_of_the_drone_explosion()

var drone_is_going_to_explode: bool = false:
	set(new_boolean_value):
		drone_is_going_to_explode = new_boolean_value
		drone_was_going_to_explode(drone_is_going_to_explode)

func logic_of_received_damage(collided_enemy: CharacterBody2D) -> void:
	if collided_enemy.is_in_group("Enemies") and collided_enemy.is_in_group("Drones"):
		emit_signal("the_enemy_just_lost_a_life", 1)


func damage_detection_received_from_the_drone(_body: Node2D) -> void:
	drone_is_going_to_explode = true

func drone_was_going_to_explode(drone_explode: bool) -> void:
	if drone_explode == true:
		emit_signal("warning_of_the_drone_explosion")

	else:
		return
