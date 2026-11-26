extends Node2D
class_name DetectionLogicEnemyScript

signal an_entity_has_just_been_registered(registered_entity: CharacterBody2D)
signal the_entity_has_just_withdrawn_from_the_collision_area()

var entity: CharacterBody2D 


var the_entity_data_can_be_sent: bool = false:
	set(new_boolean_value):
		the_entity_data_can_be_sent = new_boolean_value
		send_the_data_of_the_entity_registered_in_the_area_collision()


func an_entity_was_detected_from_the_enemy_detection_area(registered_entity: Node2D) -> void:
	if registered_entity.is_in_group("Characters_controlled_by_the_player"):
		entity = update_the_found_entity_variable(entity, registered_entity)
		the_entity_data_can_be_sent = true
		

func entity_has_just_left_the_enemy_detection_area(registered_entity: Node2D) -> void:
	if registered_entity.is_in_group("Characters_controlled_by_the_player"):
		entity = update_the_found_entity_variable(entity, null)
		the_entity_data_can_be_sent = false


@warning_ignore("unused_parameter")
func update_the_found_entity_variable(old_value_of_the_entity, new_value_of_the_entity):
	old_value_of_the_entity = new_value_of_the_entity
	return new_value_of_the_entity


func send_the_data_of_the_entity_registered_in_the_area_collision() -> void:
	if the_entity_data_can_be_sent == true:
		emit_signal("an_entity_has_just_been_registered", entity)
	elif the_entity_data_can_be_sent == false:
		emit_signal("the_entity_has_just_withdrawn_from_the_collision_area")
