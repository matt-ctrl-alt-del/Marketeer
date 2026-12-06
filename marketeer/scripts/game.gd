extends Node2D

func _ready() -> void:
	$player.play_intro_cutscene($enemy.global_position)

func _process(delta: float) -> void:
	pass

func _on_killzone_world_boundary_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn()

func _on_crate_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("Crate"):
		body.collision_layer = 1
		body.collision_mask = 1 

func _on_crate_detector_body_exited(body: Node2D) -> void:
	if body.is_in_group("Crate"):
		body.collision_layer = 2
		body.collision_mask = 2 

func _on_my_ship_label_area_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.ship_cutscene()
