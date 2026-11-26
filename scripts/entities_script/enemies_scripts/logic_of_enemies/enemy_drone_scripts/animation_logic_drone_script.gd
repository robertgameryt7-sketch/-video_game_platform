extends Node2D

@onready var damage_logic_drone_script: Node2D = %DamageReceivedLogicEnemies
@onready var animations_sprites_drone: AnimatedSprite2D = $"../../../SpriteEnemies/AnimationDrone"
@onready var life_system_enemies: Node2D = %LifeSystemEnemies
@onready var detection_logic_enemy: Node2D = %DetectionLogicEnemies
signal the_drone_explosion_animation_has_just_finished()

func _ready() -> void:
	damage_logic_drone_script.connect("warning_of_the_drone_explosion", activate_drone_explosion_animation)
	detection_logic_enemy.connect("the_drone_just_exploded_due_to_collision_with_a_entity", activate_drone_explosion_animation)
	life_system_enemies.connect("the_drone_lost_all_its_lives", activate_drone_explosion_animation)

func activate_drone_explosion_animation() -> void:
	animations_sprites_drone.play("explosion_animation_drone")
	await animations_sprites_drone.animation_finished
	emit_signal("the_drone_explosion_animation_has_just_finished")
