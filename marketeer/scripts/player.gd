extends CharacterBody2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
	
func respawn():
	get_tree().paused = true
	$AnimatedSprite2D.play("die")
	$Camera2D.zoom = Vector2.ONE * 5
	await get_tree().create_timer(1.0).timeout
	$Camera2D.zoom = Vector2.ONE * 7
	await get_tree().create_timer(1.0).timeout
	get_tree().paused = false
