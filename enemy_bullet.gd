extends Area2D

@export var SPEED = 1000

func _process(delta):
	position.y+= SPEED*delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
