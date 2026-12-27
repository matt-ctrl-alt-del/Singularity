extends Control

func _ready() -> void:
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()

func _process(delta: float) -> void:
	pass

func _on_restart_pressed() -> void:
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_quit_pressed() -> void:
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	get_tree().quit()
