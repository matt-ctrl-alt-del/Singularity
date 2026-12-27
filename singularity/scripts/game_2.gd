extends Node2D

func _ready() -> void:
	$CanvasLayer/Tracker/HBoxContainer/cube.modulate.a = 0.25

func _process(delta: float) -> void:
	pass

func _on_boundary_killzone_body_entered(body: Node2D) -> void:
	pass 

func _on_killzone_pool_1_body_entered(body: Node2D) -> void:
	pass 

func _on_area_plate_1_body_entered(body: Node2D) -> void:
	pass 

func _on_crate_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("barrels"):
		body.collision_layer = 1
		body.collision_mask = 1

func _on_crate_detector_body_exited(body: Node2D) -> void:
	if body.is_in_group("barrels"):
		body.collision_layer = 2
		body.collision_mask = 2
