extends Control

@export var next_scene : PackedScene

func _ready() -> void:
	$ColorRect/Godot.play("godot")
	await $ColorRect/Godot.animation_finished
	$ColorRect/Godot.hide()
	$ColorRect/Matt_not_found.play("matt_not_found")
	await $ColorRect/Matt_not_found.animation_finished
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_packed(next_scene)

func _process(delta: float) -> void:
	pass
