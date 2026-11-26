extends Node2D

@onready var scene_player: CharacterBody2D = $"../../Entities/Player"
@onready var proyectiles_scenes: Node2D = $"../../Proyectiles"
@onready var bullet_location = preload("res://Scenes/Proyectiles/bullet_thrown.tscn")

func _ready() -> void:
	scene_player.connect("player_just_fired_a_bullet", player_launched_an_attack)

func player_launched_an_attack(pos: Vector2, dir: Vector2) -> void:
	var appear_bullet = bullet_location.instantiate() as Area2D
	proyectiles_scenes.add_child(appear_bullet)
	appear_bullet.setup(pos, dir)
