extends CharacterBody2D

var gravity := 18.5
var jump_height := -360.0

func _ready() -> void:
	pass # add particles emitting here

func _physics_process(delta: float) -> void:
	var input_x: float = Input.get_axis("move_left", "move_right")
	velocity.x = input_x * get_player_speed()
	
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_height
	
	velocity.y += gravity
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
		$Camera2D.zoom = Vector2.ONE * 2.8
		$Camera2D.drag_horizontal_enabled = false
		$Camera2D.drag_vertical_enabled = false
		return "jump"
		
	if is_moving:
		if Input.is_action_pressed("sprint"):
			return "walk"
		if Input.is_action_pressed("move_down"):
			$Camera2D.zoom = Vector2.ONE * 4.0
			$Camera2D.drag_horizontal_enabled = false
			$Camera2D.drag_vertical_enabled = false
			return "crouch_walk"
		$Camera2D.zoom = Vector2.ONE * 3.0
		$Camera2D.drag_horizontal_enabled = true
		$Camera2D.drag_vertical_enabled = true
		return "walk"
		
	if Input.is_action_pressed("move_down"):
		return "crouch_walk"
	return "walk"

func respawn():
	get_tree().paused = true
	$AnimatedSprite2D.play("die")
	$Camera2D.global_position = self.global_position + Vector2(0,50)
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
	self.global_position = Vector2(-17.0,-45.0)
	$Camera2D.limit_top = 0
	$Camera2D.limit_bottom = 0
	get_tree().call_group("chase_enemies", "reset_enemy")
