extends Area2D

@export var speed := 100.0
var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	add_to_group("chase_enemies")
	body_entered.connect(_on_body_entered) 

func _physics_process(delta: float) -> void:
	position.x += speed * delta	

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("respawn"):
		body.respawn()

func reset_enemy() -> void:
	global_position = start_position
