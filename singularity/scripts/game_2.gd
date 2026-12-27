extends Node2D

var end_done := false

func _ready() -> void:
	$CanvasLayer/DiedLabel.hide()
	$CanvasLayer/EndLabel.hide()
	$CanvasLayer/Tracker/HBoxContainer/cube.modulate.a = 0.25
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()

func _process(delta: float) -> void:
	pass

func _on_boundary_killzone_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn()  

func _on_killzone_pool_1_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/DiedLabel.show()
		body.respawn() 

func _on_area_plate_1_body_entered(body: Node2D) -> void:
	pass 

func _on_cube_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$CanvasLayer/Tracker/HBoxContainer/cube.modulate.a = 1.0 
		$Items/cube.queue_free()

func _on_exit_body_entered(body: Node2D) -> void:
	if end_done == false:
		end_done = true
		$player/Camera2D.process_mode = Node.PROCESS_MODE_ALWAYS
		$CanvasLayer/Water_transition.process_mode = Node.PROCESS_MODE_ALWAYS
		$CanvasLayer/EndLabel.show()
		get_tree().paused = true
		$player/Camera2D.zoom = Vector2.ONE * 2
		await get_tree().create_timer(2.0).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1
		await get_tree().create_timer(2.0).timeout
		$player/Camera2D.zoom = Vector2.ONE * 0.5
		await get_tree().create_timer(2.0).timeout
		$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
		await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
		get_tree().paused = false
		get_tree().change_scene_to_file("res://scenes/end_screen.tscn")
	

func _on_barrel_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("barrels"):
		body.collision_layer = 1
		body.collision_mask = 1 

func _on_barrel_detector_body_exited(body: Node2D) -> void:
	if body.is_in_group("barrels"):
		body.collision_layer = 2
		body.collision_mask = 2 
