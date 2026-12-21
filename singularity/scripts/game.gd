extends Node2D

var door1_opened := false
var terminal1_opened := false
var area_1_entered := false

func _ready() -> void:
	$CanvasLayer/DiedLabel.hide()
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
		$CanvasLayer/DiedLabel.show()
		body.respawn() 

func _on_area_plate_1_body_entered(body: Node2D) -> void:
	$Pressure_plates/Pressure_plate/AnimatedSprite2D.play("stepped_on")
	await $Pressure_plates/Pressure_plate/AnimatedSprite2D.animation_finished
	if body.name == "player" and door1_opened == false:
		door1_opened = true
		$Terminal/Terminal1/Waypoint_Marker.hide()
		$player/Camera2D.global_position = $Doors/door.global_position
		$Doors/door/AnimationPlayer.play("open_door")
		await $Doors/door/AnimationPlayer.animation_finished
		$player/Camera2D.global_position = $player.global_position

func _on_area_terminal_1_body_entered(body: Node2D) -> void:
	if body.name == "player" and terminal1_opened == false:
		terminal1_opened = true
		print("Terminal opened.")
		$CanvasLayer/Water_transition.show()
		$CanvasLayer/Water_transition/AnimatedSprite2D.play("transparent_fade_in")
		await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
		get_tree().change_scene_to_file("res://scenes/game_terminal.tscn")

func _on_area_1_body_entered(body: Node2D) -> void:
	if body.name == "player" and area_1_entered == false:
		area_1_entered = true
		$player/Camera2D.screen_shake(50.0, 400.0)
		$player/Camera2D.zoom = Vector2.ONE * 2.25
		await get_tree().create_timer(1.0).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.5

func _on_area_1_body_exited(body: Node2D) -> void:
	if body.name == "player":
		$player/Camera2D.zoom = Vector2.ONE * 2.25
		await get_tree().create_timer(1.0).timeout
		$player/Camera2D.zoom = Vector2.ONE * 3.0
