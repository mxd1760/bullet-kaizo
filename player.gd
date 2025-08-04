extends CharacterBody2D

@export var bullet:PackedScene = null
@export var MOVE_SPEED = 15000
@export var REST_SPEED = -1000
@export var BULLET_DELAY=0.2

var score = 0:
	set(v):
		score = v
		$CanvasLayer/Label.text = "Score: "+str(v)
		
@export var MAX_HEALTH = 100
@onready var health = MAX_HEALTH:
	set(v):
		health = v
		$CanvasLayer/TextureProgressBar.value = v*($CanvasLayer/TextureProgressBar.max_value/MAX_HEALTH)

var can_shoot = true


func _process(delta):
	print(health)
	
	velocity = Vector2(0,REST_SPEED*delta)
	if Input.is_action_pressed("forward"):
		velocity.y += -delta*MOVE_SPEED
	if Input.is_action_pressed("back"):
		velocity.y += delta*MOVE_SPEED
	velocity.x = Input.get_axis("left","right")*delta*MOVE_SPEED
	
	move_and_slide()
	
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot_bullet()
		
func shoot_bullet():
	# 1 make copyww
	var nb = bullet.instantiate()
	# 2 setup
	nb.position = position
	nb.body_entered.connect(_on_bullet_body_entered)
	# 3 add to world
	get_tree().current_scene.add_child(nb)
	can_shoot = false
	$Timer.start(BULLET_DELAY)


func _on_bullet_body_entered(body: Node2D) -> void:
	score += body.take_damage_and_give_score()
	pass # Replace with function body.


func take_damage(amount = 5):
	health -= amount
	


func _on_timer_timeout() -> void:
	can_shoot = true
	pass # Replace with function body.



	
	pass # Replace with function body.
