extends StaticBody2D

@export var SCROLL_SPEED = 100


func _process(delta):
	var speed = -delta*SCROLL_SPEED
	position.y += speed
	constant_linear_velocity = Vector2(0,speed)
	
