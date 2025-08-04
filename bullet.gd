extends Area2D

@export var BULLET_SPEED = 1000

func _process(delta):
	position.y -= BULLET_SPEED*delta


func die() -> void:
	queue_free()
	pass # Replace with function body.
