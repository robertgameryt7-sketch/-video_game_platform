extends Node2D

signal apply_gravity_player(velocity: Vector2)

@export var gravity: Vector2 = Vector2(0, 10)

func _physics_process(_delta: float) -> void:
	apply_gravity()


func apply_gravity():
	emit_signal("apply_gravity_player", gravity)
