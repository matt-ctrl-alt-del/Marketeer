extends Node2D

var minerals_collected := 0

var door_opened:= false

func _ready() -> void:
	modulate_tracker()
	$player.play_intro_cutscene($enemy.global_position)
	$Flags/Flag2/PointLight2D7.hide()
	$Flags/Flag/PointLight2D8.hide()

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
	$Flags/Flag/PointLight2D8.show()

func _on_mineral_2_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral2/Waypoint_Marker.hide()
		$Minerals/Mineral2.queue_free()

func _on_mineral_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral3.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral3/Waypoint_Marker.hide()
		$Minerals/Mineral3.queue_free()

func _on_mineral_4_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral4.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral4/Waypoint_Marker.hide()
		$Minerals/Mineral4.queue_free()

func _on_mineral_5_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral5.modulate.a = 1.0
		collect_mineral()
		$Minerals/Mineral5/Waypoint_Marker.hide()
		$Minerals/Mineral5.queue_free() 

func _on_marketeer_body_entered(body: Node2D) -> void:
	$marketeer/Waypoint_Marker.hide()
	$marketeer/PointLight2D7.hide()
	$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Mineral3.hide()
	$CanvasLayer/Tracker/HBoxContainer/Mineral4.hide()
	$CanvasLayer/Tracker/HBoxContainer/Mineral5.hide()
	minerals_collected = 0

func _on_pressure_plate_detector_body_entered(body: Node2D) -> void:
	$Floor_Buttons/pressure_plate/AnimatedSprite2D.play("stepped_on")
	await $Floor_Buttons/pressure_plate/AnimatedSprite2D.animation_finished
	if door_opened == false:
		door_opened = true
		$player/Camera2D.global_position = $Doors/Door.global_position
		$player/Camera2D.screen_shake(15, 8.0)
		$Doors/Door/AnimationPlayer.play("open_door")
		await $Doors/Door/AnimationPlayer.animation_finished
		$player/Camera2D.global_position = $player.global_position

func _on_mineral_6_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral1.modulate.a = 1.0
		collect_mineral()
		$NewMinerals/Mineral6.queue_free()

func _on_mineral_7_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/Mineral2.modulate.a = 1.0
		collect_mineral()
		$NewMinerals/Mineral7.queue_free()

func _on_flag_2_body_entered(body: Node2D) -> void:
	$Flags/Flag2/PointLight2D7.show()
	if body.name == "player":
		body.play_end2_cutscene()
