"""extends "res://src/Actors/Actor.gd"

func _ready() -> void:
	set_physics_process(false)
	velocity.x = -speed.x

func _on_StompDetector_body_entered(body):
	if body.global_position.y < get_node("StompDetector").global_position.y:
		return
	queue_free()
	get_node("CollisionShape2D").set_deferred("disable", true)


func _physics_process(delta : float) -> void:
	velocity.y += gravity*delta
	if is_on_wall():
		velocity.x *= -1.0
	velocity.y = move_and_slide(velocity, FLOOR_NORMAL).y
"""

extends "res://src/Actors/Actor.gd"

func _ready() -> void:
	set_physics_process(false)
	velocity.x = -speed.x

func _on_StompDetector_body_entered(body: PhysicsBody2D) -> void:
	# Only proceed if the body is the player (you might want to add additional checks)
	if body.global_position.y > get_node("StompDetector").global_position.y - 10:
		return  # Collision from side or bottom - ignore
	# Collision from top - kill enemy
	queue_free()
	get_node("CollisionShape2D").set_deferred("disabled", true)
	if body.name == "player":
		ScoreManager.kill_enemy()


func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	if is_on_wall():
		velocity.x *= -1.0
	velocity.y = move_and_slide(velocity, FLOOR_NORMAL).y
