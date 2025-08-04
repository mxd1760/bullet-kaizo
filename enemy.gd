extends CharacterBody2D


@export var bullet:PackedScene = null


@export var points_value = 5
@export var health = 2

func _on_shoot_timer_timeout() -> void:
	shoot()
	pass # Replace with function body.


func shoot():
	var b = bullet.instantiate()
	b.position = position
	b.body_entered.connect(enemy_bullet_hit)
	get_tree().current_scene.add_child(b)
	
func enemy_bullet_hit(body:Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage()

func take_damage_and_give_score(damage=1):
	health -= damage
	if health<=0:
		queue_free()
		return points_value
	else:
		return 0
