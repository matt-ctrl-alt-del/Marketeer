extends Node2D

var minerals_collected := 0

func _ready() -> void:
	modulate_tracker()
	$player.play_intro_cutscene($enemy.global_position)

func modulate_tracker():
	$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral3.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral4.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral5.modulate.a = 0.25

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

func collect_mineral():
	minerals_collected += 1
	print("Minerals Collected: " + str(minerals_collected))

func _on_mineral_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		collect_mineral()
		$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 1.0
		$Minerals/Mineral1.queue_free()
