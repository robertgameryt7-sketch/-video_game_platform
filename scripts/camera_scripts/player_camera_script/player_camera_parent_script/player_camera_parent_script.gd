extends Camera2D

#@onready var detect_tilemaplayer_logic_collisions_player_camera_script: Node2D =  $"../PlayerCameraScripts"

#func _ready() -> void:
	#detect_tilemaplayer_logic_collisions_player_camera_script.connect("send_all_camera_boundaries_to_the_parent_script", data_received_to_perform_collisions_with_the_tile_map_layer_of_the_level)

#func data_received_to_perform_collisions_with_the_tile_map_layer_of_the_level(limit_l, limit_t, limit_r, limit_b) -> void:
	#limit_left = int(limit_l)
	#limit_top = int(limit_t)
	#limit_right = int(limit_r)
	#limit_bottom = int(limit_b)
