extends Node2D

@onready var damage_logic_drone_script: Node2D = %DamageReceivedLogicEnemies
@onready var animations_sprites_drone: AnimatedSprite2D = $"../../../SpriteEnemies/AnimationDrone"
@onready var life_system_enemies: Node2D = %LifeSystemEnemies
@onready var detection_logic_enemy: Node2D = %DetectionLogicEnemies
signal the_drone_explosion_animation_has_just_finished()

func _ready() -> void:
	damage_logic_drone_script.connect("warning_of_the_drone_explosion", activate_drone_explosion_animation)
	detection_logic_enemy.connect("the_drone_is_going_to_explode", activate_drone_explosion_animation)
	life_system_enemies.connect("the_entity_has_just_died", activate_drone_explosion_animation)

# Esta función se encarga de reproducir la animación de explosión del drone cuando  es llamada. Además de avisar cuando la animación de explosión haya finalizado.
# Va a emitir la señal de  "the_drone_explosion_animation_has_just_finished" para indicar que la explosión del drone acaba de finalizar.
# Esto sirve para indicar al script del characterBody2D de la entidad realiza el metodo qu

func activate_drone_explosion_animation() -> void:
	animations_sprites_drone.play("explosion_animation_drone")
	await animations_sprites_drone.animation_finished
	emit_signal("the_drone_explosion_animation_has_just_finished")
