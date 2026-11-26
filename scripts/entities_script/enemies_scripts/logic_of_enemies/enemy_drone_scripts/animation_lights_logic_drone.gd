extends Node2D

@onready var drone_head_light: PointLight2D = %DroneHeadlight

func _process(_delta: float) -> void:
	create_light_animation_drone_header()

func create_light_animation_drone_header() -> void:
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(drone_head_light, "energy", 5.0, 0.3)
	tween.tween_property(drone_head_light, "energy", 16.0, 0.3)
