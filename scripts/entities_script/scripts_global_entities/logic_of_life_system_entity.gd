extends Node
class_name LogicLifeSystemEntity

# Esta función sirve para  que otros scripts dependiendo de la logica que necesiten. Se enteren que la variable current_health acaba de modificar su valor.  
signal damage_was_done_to_the_entity

# Esta función sirve para que otros scripts dependiendo de la logica que necesiten. que variable current_health tiene el valor de 0 o un valor negativo. Lo cual significa que la entidad acaba de morir.
signal the_entity_has_just_died()

# Estas tres variables van a poder ser costumizadas dependiendo de lo que requiera la entidad y su logica.

# El valor maximo de vida de la entidad
@export var max_health: int

# Este Timer sirve para indicar por cuanto tiempo la entidad va a ser invencible dependiendo de los segundos los cuales sea costumizxado.
# Tambien para indicarnos si el tiempo de invulnerabilidad acaba de terminar para desabilitar el modo de invencibilidad de la entidad. 
@export var invulnerability_timer: Timer

# Esta variable a exportar sirve como verificación a los segundos los segundos los cuales tiene que tener la variable invulnerability_timer
@export var invulnerability_time: float

# Esta variable se encarga de almacenar la vida total la cual tiene la entidad dependiendo de toda la logicaa que sucede dentro del código.
# Esta variable siempre va  a tener el valor de max_health al empezar el videojuego
# Es una variable de tipo Float para diferentes tipos de enemigos los cuales necesiten un formato distinto de vidas.
# Para asegurar que el nuevo valor de la variable (dependiendo si  es modificada dependiendo de la logica del script) se vuelve de manera global el nuevo dato. realizamos el metodo set() el cual tiene como objetivo retornar el nuevo valor de la variable de manera global en al función return_to_the_new_life_of_the_entity y el parametro el cual se le este pasando es el nuevo valor de vida de la entidad.

var current_health: int:
	set(new_entity_life_value):
		if current_health == new_entity_life_value:
			return
		current_health = return_to_the_new_life_of_the_entity(new_entity_life_value)

var the_entity_is_invincible: bool = false:
	set(new_boolean_value):
		the_entity_is_invincible = return_the_entity_is_invincible(new_boolean_value)

func  _ready() -> void:
	current_health = max_health

# Esta función sirve como apoyo para modificar la variable current_health a nivel de todo el script. Dependiendo del parametro que reciba "new_entity_life_value"

# Esta función tiene la responsabilidad de retornar a nivel global el nuevo valor de la variable "the_entity_is_invincible" dependiendo del valor el cual se le haya asignado en la logica de nuestro script.
# Parametros: Nuevo valor booleando de la variable "new_entity_value"
# Si el nuevo valor es verdadero va a retornar True
# Si no es el caso va a retornar false

func return_the_entity_is_invincible(new_value) -> bool:
	if new_value == true:
		return true
	else: 
		return false

func return_to_the_new_life_of_the_entity(new_entity_life_value) -> int:
	current_health = new_entity_life_value
	return current_health


func take_damage(amount: int) -> void:
	if enemy_damage_check(amount) or is_invincible_the_entity() == false:
		return 
	else:
		current_health = subtract_the_new_life_of_the_entity(amount)
		the_entity_is_invincible = true
		invulnerability_timer.start()
		life_event_notifier()

# Esta función se dedica a avisar a los demás scripts sobre la cantidad actual de la vida de la entidad dependiendo de los requisitos los cuales se este pidiendo dentro de la función.
# Acciones: 
# . Avisar que la cantidad de la variable current_health acaba de disminuir.
# . Avisar que si la cantidad de la variable current_health a 0. Lo cual significa que la entidad acaba de morir.

func life_event_notifier() -> void:
	emit_signal("damage_was_done_to_the_entity")
	if is_dead_the_entity():
		emit_signal("the_entity_has_just_died")

# Esta función se dedica a restar dependiendo del parametro que reciba (amount_of_damage) a la variable global "current_health", retornando el nuevo valor que va a recibir current_health a valor global.

func subtract_the_new_life_of_the_entity(amount_of_damage) -> int:
	current_health -= amount_of_damage
	return current_health

# Esta función booleana tiene el proposito de verificar si la variable current_health tiene un valor negativo o es igual a cero lo ual significa que la entidad acaba de morir.
# Retorna True si lo mencionado anteriormente se acaba de cumplir.
# Retorna false si cualquier otro caso sucede.

func is_dead_the_entity() -> bool:
	if current_health <= 0:
		return true
	else:
		return false

# Esta función se dedica a verificar si el Timer el cual verifica que la entidad es invencible, es menor a a la cantidad de la variable invulnerability_time la cual es el limite del tiempo de invisibilidad de la entidad.
# De esta manera verificamos que aun la entidad no ha terminado de completar su tiempo de invencibilidad.
# Va retornar true si  el el tiempo del timer "invulnerability_timer".time_left es menor a la cantidad de invulnerability_time
# Si no es el caso va a retornar false en cualquier otro caso.

func is_invincible_the_entity() -> bool:
	if invulnerability_timer.time_left <  invulnerability_time:
		print("El condicional de la función is_invincible_the_entity es igual a true", invulnerability_timer.time_left)
		return true
	else:
		print("El condicional de la función is_invincible_the_entity es igual a false", invulnerability_timer.time_left)
		return false

# Esta función se dedica a verificar dependiendo del valor del parametro que recibie "amount". Si se puede realizar una logica respectiva en el codigo
# La función va a retornar true el valor el cual se quiere quitar de vida es negativo o si la entidad esta muerta.
# Si no es el caso la función va a retornar false.

func enemy_damage_check(amount: int) -> bool:
	if amount <= 0 or is_dead_the_entity():
		return true
	else:
		return false
