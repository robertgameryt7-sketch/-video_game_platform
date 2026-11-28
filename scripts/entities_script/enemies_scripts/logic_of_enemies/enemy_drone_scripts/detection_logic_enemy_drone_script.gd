extends DetectionLogicEnemyScript

signal the_drone_is_going_to_explode

@onready var collision_explosion_area: Area2D = %CollisionExplosionArea

func _ready() -> void:
	collision_explosion_area.connect("body_entered",the_enemy_has_just_detected_a_collision_with_an_entity)


func the_enemy_has_just_detected_a_collision_with_an_entity(entity_collision: Node2D) -> void:
	if entity_collision.is_in_group("Characters_controlled_by_the_player"):
		emit_signal("the_drone_is_going_to_explode")
