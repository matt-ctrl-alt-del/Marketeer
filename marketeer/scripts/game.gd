extends Node2D

func _ready() -> void:
	$CanvasLayer/Fade_transition.show()
	$CanvasLayer/Fade_transition/AnimationPlayer.play("fade_out")
	await $CanvasLayer/Fade_transition/AnimationPlayer.animation_finished
	$CamvasLayer/Fade_transition.hide()

func _process(delta: float) -> void:
	pass
