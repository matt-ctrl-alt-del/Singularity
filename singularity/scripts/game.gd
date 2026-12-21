extends Node2D

func _ready() -> void:
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()
	await get_tree().create_timer(1.0).timeout
	$player.play_intro()

func _process(delta: float) -> void:
	pass

func _on_boundary_killzone_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn() 

func _on_killzone_pool_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn() 
