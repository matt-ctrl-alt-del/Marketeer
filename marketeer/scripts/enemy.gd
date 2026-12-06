extends Area2D

@export var speed := 100.0
@export var start_delay := 5.0
@export var stop_position_x := 850.0
var start_position: Vector2
var can_move := false

func _ready() -> void:
	start_position = global_position
	add_to_group("chase_enemies")
	body_entered.connect(_on_body_entered) 
	start_countdown()

func _physics_process(delta: float) -> void:
	if not can_move:
		return
	if global_position.x >= stop_position_x:
		can_move = false
		return
	position.x += speed * delta	

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("respawn"):
		body.respawn()

func reset_enemy() -> void:
	global_position = start_position
	start_countdown()

func start_countdown() -> void:
	can_move = false
	await get_tree().create_timer(start_delay).timeout
	can_move = true
