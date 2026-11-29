extends Node

@onready var animated_sprite_2d: AnimatedSprite2D =  %AnimatedSprite2DNagonFord
@onready var attack_logic_nagonford: Node2D = %AttackLogicNagonFord

func _ready() -> void:
	attack_logic_nagonford.connect("send_location_data", guide_the_entity_to_its_correct_position)

#

func guide_the_entity_to_its_correct_position(target_position_x, entity_position_x) -> void:
	var orientation: float  = signf(target_position_x - entity_position_x)
	animated_sprite_2d.flip_h = true if orientation == -1.0 else false
