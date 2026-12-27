extends Control

func _ready() -> void:
	$Water_transition.hide()
	$ColorRect/Matt.hide()
	$ColorRect/Clock.hide()
	$ColorRect/Godot.play("default")
	await $ColorRect/Godot.animation_finished
	$ColorRect/Godot.hide()
	$ColorRect/Clock.show()
	await get_tree().create_timer(3.0).timeout
	$ColorRect/Matt.show()
	$ColorRect/Clock.hide()
	$ColorRect/Matt.play("default")
	await $ColorRect/Matt.animation_finished
	$Water_transition.show()
	$Water_transition/AnimatedSprite2D.play("transparent_fade_in")
	await $Water_transition/AnimatedSprite2D.animation_finished
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _process(delta: float) -> void:
	pass
