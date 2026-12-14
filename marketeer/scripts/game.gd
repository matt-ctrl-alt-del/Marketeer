extends Node2D

var minerals_collected := 0
var mineral1_collected := false
var mineral2_collected := false
var mineral3_collected := false
var mineral4_collected := false
var mineral5_collected := false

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
		$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 1.0
		collect_mineral()
		if mineral1_collected == false:
			$Minerals/Mineral1/Waypoint_Marker.hide()
		$Minerals/Mineral1.queue_free()

func _on_zoom_out_area_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.in_zoom_area = true
		$player/Camera2D.screen_shake(50.0, 500.0)
		$player/Camera2D.zoom = Vector2.ONE * 2.5
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.5
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.0
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 0.75
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 0.60

func _on_zoom_out_area_body_exited(body: Node2D) -> void:
	if body.name == "player":
		$player/Camera2D.screen_shake(0.0, 0.0)
		$player/Camera2D.zoom = Vector2.ONE * 0.75
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.0
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.5
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.5
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 3.0
		body.in_zoom_area = true

func _on_flag_body_entered(body: Node2D) -> void:
	$player.play_end_cutscene()

func _on_mineral_2_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral2.queue_free()

func _on_mineral_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral3.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral3.queue_free()

func _on_mineral_4_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral4.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral4.queue_free()

func _on_mineral_5_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral5.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral5.queue_free() 

func _on_marketeer_body_entered(body: Node2D) -> void:
	$Minerals/Mineral1/Waypoint_Marker.hide()
	$Minerals/Mineral2/Waypoint_Marker.hide()
	$Minerals/Mineral3/Waypoint_Marker.hide()
	$Minerals/Mineral4/Waypoint_Marker.hide()
	$Minerals/Mineral5/Waypoint_Marker.hide()
	$marketeer/Waypoint_Marker.hide()
	$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral3.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral4.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral5.modulate.a = 0.25
	minerals_collected = 0
