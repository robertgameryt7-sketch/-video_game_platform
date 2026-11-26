extends DamageReceivedLogicEnemies

func logic_of_received_damage(collided_enemy: CharacterBody2D) -> void:
	if collided_enemy.is_in_group("Enemies") and collided_enemy.is_in_group("NagonFord"):
		emit_signal("the_enemy_just_lost_a_life", 1)
