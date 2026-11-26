extends DetectionLogicEnemyScript

signal the_drone_just_exploded_due_to_collision_with_a_entity()



func the_enemy_has_just_detected_a_collision_with_an_entity(entity_collision: Node2D) -> void:
	if entity_collision.is_in_group("Characters_controlled_by_the_player"):
		emit_signal("the_drone_just_exploded_due_to_collision_with_a_entity")
	else:
		return
