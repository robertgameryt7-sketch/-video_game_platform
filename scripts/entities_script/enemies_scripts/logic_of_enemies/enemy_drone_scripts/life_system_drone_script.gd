extends LifeSystemEnemies

signal the_drone_lost_all_its_lives()

func _ready() -> void:
	life_of_the_enemy = 3

# Esta función esta siendo recordarda para el drone ya que va  a ser escuchado por el script de animaciones para una vez termine la animación se diriga al script padre para desaparecer al jugador
func logic_of_how_many_lives_does_the_enemy_have() -> void:
	if life_of_the_enemy <= 0:
		emit_signal("the_drone_lost_all_its_lives")

func the_enemy_just_exploded_due_to_collision_with_the_player() -> void:
	pass
