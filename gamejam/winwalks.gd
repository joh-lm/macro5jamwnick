extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	$KidAnim.speed_scale = 1
	$KidAnim.play("kid_walk_left")
	$Light.enabled = false
	move_and_slide()
