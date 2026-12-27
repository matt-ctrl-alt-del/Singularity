extends Node2D

func _ready() -> void:
	$CanvasLayer/DiedLabel.hide()
	$CanvasLayer/CompletedLabel.hide()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()
	$CanvasLayer/StartLabel.show()
	await get_tree().create_timer(5.0).timeout
	$CanvasLayer/StartLabel.hide()

func _process(delta: float) -> void:
	pass

func _on_exit_body_entered(body: Node2D) -> void:
	$CanvasLayer/CompletedLabel.show()
	$player_terminal/Camera2D.screen_shake(50.0,200.0)
	await get_tree().create_timer(2.0).timeout
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
	get_tree().change_scene_to_file("res://scenes/game2.tscn")

func _on_killzone_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("Player died.")
		$CanvasLayer/DiedLabel.show()
		$player_terminal/Camera2D.zoom = Vector2.ONE * 2
		get_tree().create_timer(2.0).timeout
		$player_terminal/Camera2D.zoom = Vector2.ONE * 1
		get_tree().create_timer(2.0).timeout
		$player_terminal/Camera2D.zoom = Vector2.ONE * 3.
		get_tree().reload_current_scene()
