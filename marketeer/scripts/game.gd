extends Node2D

func _ready() -> void:
	$player.play_intro_cutscene($enemy.global_position)

func _process(delta: float) -> void:
	pass

func _on_killzone_world_boundary_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn()
