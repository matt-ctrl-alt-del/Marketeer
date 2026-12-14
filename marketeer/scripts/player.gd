extends CharacterBody2D

var gravity := 18.5
var jump_height := -360.0
var wind_velocity: Vector2 = Vector2.ZERO

var show_ship_cutscene := false
var in_zoom_area := false
var show_end_cutscene := false

var checkpoint := false
var end_cutscene_played := false
var end2_cutscene_played := false

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	var input_x: float = Input.get_axis("move_left", "move_right")
	velocity.x = input_x * get_player_speed()
	
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_height
	
	velocity.y += gravity if wind_velocity.y == 0.0 else 0.0
	velocity += wind_velocity * 0.4
	move_and_slide()
	$AnimatedSprite2D.play(frame_animation())
		
func get_player_speed() -> float:
	if Input.is_action_pressed("sprint"):
		return 130.0
	if Input.is_action_pressed("move_down"):
		return 25.0
	return 110.0
	
func frame_animation() -> String:
	var is_moving: bool = velocity.x != 0
	if is_moving:
		$AnimatedSprite2D.flip_h = velocity.x < 0
		
	if !is_on_floor() and velocity.y < 0:
		if not in_zoom_area:
			$Camera2D.zoom = Vector2.ONE * 2.8
			$Camera2D.drag_horizontal_enabled = false
			$Camera2D.drag_vertical_enabled = false
			return "jump"
		
	if is_moving:
		if Input.is_action_pressed("sprint"):
			return "walk"
		if Input.is_action_pressed("move_down"):
			if not in_zoom_area:
				$Camera2D.zoom = Vector2.ONE * 4.0
				$Camera2D.drag_horizontal_enabled = false
				$Camera2D.drag_vertical_enabled = false
				$Camera2D.limit_top = -1000000000
				$Camera2D.limit_bottom = 1000000000
			return "crouch_walk"
		if not in_zoom_area:
			$Camera2D.zoom = Vector2.ONE * 3.0
			$Camera2D.drag_horizontal_enabled = true
			$Camera2D.drag_vertical_enabled = true
			$Camera2D.limit_top = -1000000000
			$Camera2D.limit_bottom = 1000000000
		return "walk"
		
	if Input.is_action_pressed("move_down"):
		return "crouch_walk"
	return "walk"

func respawn():
	$Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true
	$Camera2D.screen_shake(0.0, 0.0)
	$AnimatedSprite2D.play("die")
	$Camera2D.global_position = self.global_position 
	$Camera2D.limit_top = -1000000000
	$Camera2D.limit_bottom = 1000000000
	await get_tree().create_timer(1.0).timeout
	$Camera2D.zoom = Vector2.ONE * 1.5
	await get_tree().create_timer(1.0).timeout
	$Camera2D.zoom = Vector2.ONE * 1
	await get_tree().create_timer(1.0).timeout
	var death_screen = get_tree().get_first_node_in_group("death_screen")
	if death_screen:
		await death_screen.show_death_screen()
	get_tree().paused = false
	$Camera2D.zoom = Vector2.ONE * 3
	if checkpoint == false:
		self.global_position = Vector2(-580.0,34.0)
	if checkpoint == true:
		self.global_position = Vector2(6394.0,-85.0)
	get_tree().call_group("chase_enemies", "reset_enemy")
	$Camera2D.process_mode = Node.PROCESS_MODE_INHERIT
	play_intro_cutscene(Vector2(-1011.0,-80.0))

func play_intro_cutscene(enemy_position: Vector2) -> void:
	$Node2D/NeedRunLabel.hide()
	$Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true
	$Camera2D.global_position = Vector2(-580.0,34.0)
	await get_tree().create_timer(0.5).timeout
	$Camera2D.zoom = Vector2.ONE * 2.0
	await get_tree().create_timer(0.5).timeout
	$Camera2D.zoom = Vector2.ONE * 1.0
	await get_tree().create_timer(0.5).timeout
	$Camera2D.global_position = enemy_position
	$Camera2D.screen_shake(30.0, 8.0)
	await get_tree().create_timer(2.0).timeout
	$Camera2D.global_position = global_position
	$Camera2D.screen_shake(50.0, 500.0)
	$Camera2D.zoom = Vector2.ONE * 2.0
	await get_tree().create_timer(0.5).timeout
	$Camera2D.zoom = Vector2.ONE * 3.0
	await get_tree().create_timer(0.5).timeout
	get_tree().paused = false
	$Camera2D.process_mode = Node.PROCESS_MODE_INHERIT
	$Node2D/NeedRunLabel.show()
	await get_tree().create_timer(12.0).timeout
	$Node2D/NeedRunLabel.text = "[shake rate=20.0 level=5]Phew![/shake]"
	await get_tree().create_timer(3.0).timeout
	$Node2D/NeedRunLabel.hide()

func ship_cutscene() -> void:
	if show_ship_cutscene == false:
		$Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = true
		$Node2D/NeedRunLabel.text = "[shake rate=20.0 level=5]That was my ship![/shake]"
		$Node2D/NeedRunLabel.global_position = global_position + Vector2(0,-20)
		$Node2D/NeedRunLabel.show()
		$Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(1.5).timeout
		$Camera2D.zoom = Vector2.ONE * 1.0
		await get_tree().create_timer(1.5).timeout
		$Camera2D.zoom = Vector2.ONE * 3.0
		await get_tree().create_timer(2.0).timeout
		$Node2D/NeedRunLabel.global_position = global_position + Vector2(0,-40)
		$Node2D/NeedRunLabel.text = "[shake rate=20.0 level=5]Now I need to collect minerals![/shake]"
		await get_tree().create_timer(2.0).timeout
		$Node2D/NeedRunLabel.hide()
		get_tree().paused = false
		$Camera2D.process_mode = Node.PROCESS_MODE_INHERIT
		show_ship_cutscene = true

func play_end_cutscene():
	if end_cutscene_played == false:
		$Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().paused = true
		$Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 1.0
		await get_tree().create_timer(2.0).timeout
		$Camera2D.global_position = Vector2(4280,-400)
		await get_tree().create_timer(2.0).timeout
		$Camera2D.global_position = Vector2(3430,-350)
		await get_tree().create_timer(2.0).timeout
		$Camera2D.global_position = Vector2(2330,-75)
		await get_tree().create_timer(2.0).timeout
		$Camera2D.global_position = Vector2(850,30)
		await get_tree().create_timer(2.0).timeout
		$Camera2D.global_position = $".".global_position
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 3.0
		await get_tree().create_timer(5.0).timeout
		$Camera2D.global_position = $".".global_position
		get_tree().paused = false
	else:
		return
	
func play_end2_cutscene():
	if end2_cutscene_played == false:
		$Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().paused = true
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 1.0
		await get_tree().create_timer(2.0).timeout
		$Camera2D.zoom = Vector2.ONE * 0.5
		await get_tree().create_timer(2.0).timeout
