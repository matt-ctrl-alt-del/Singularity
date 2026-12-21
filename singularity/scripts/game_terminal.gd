extends Node2D

func _ready() -> void:

	$CanvasLayer/CompletedLabel.hide()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()

func _process(delta: float) -> void:
	pass

func _on_exit_body_entered(body: Node2D) -> void:
	$CanvasLayer/CompletedLabel.show()
	await get_tree().create_timer(2.0).timeout
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
	get_tree().change_scene_to_file("res://scenes/game.tscn")
# Temporary end of the game
