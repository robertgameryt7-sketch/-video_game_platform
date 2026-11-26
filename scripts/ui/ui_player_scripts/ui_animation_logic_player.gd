extends Control

@onready var sprite_marker_ui_player : Sprite2D = $"../../AimMarker"
@onready var attack_logic_player_scripts :Node2D = $"../../../ScriptsPlayer/AttackLogicPlayer"

func _ready() -> void:
	attack_logic_player_scripts.connect("attack_warning_from_player", update_aim_marker_animation_for_player_shot)

func _process(_delta: float) -> void:
	orient_the_direction_of_the_marker_ui_player()

func orient_the_direction_of_the_marker_ui_player() -> void:
	var speed_of_the_marker: int = 40
	sprite_marker_ui_player.position = get_local_mouse_position().normalized() * speed_of_the_marker

func update_aim_marker_animation_for_player_shot() -> void:
	var tween = create_tween()
	tween.tween_property(sprite_marker_ui_player, "scale", Vector2(0.1, 0.1), 0.2)
	tween.tween_property(sprite_marker_ui_player, "scale", Vector2(0.5, 0.5), 0.4)
