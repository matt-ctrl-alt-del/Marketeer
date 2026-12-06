extends Node2D

func _ready() -> void:
	$player/Camera2D.position = Vector2(-17,-45)

func _process(delta: float) -> void:
	pass

func _on_killzone_world_boundary_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn()
