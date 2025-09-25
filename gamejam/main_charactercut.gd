extends CharacterBody2D

@onready var parent = get_parent() as PathFollow2D

const SPEED = 500.0



func _physics_process(delta: float) -> void:
	$Light.enabled = false
	var velY = parent.position.y
	var velX = parent.position.x 

	if velY > -180.4:
		$KidAnim.speed_scale = 1
		$KidAnim.play("kid_walk_up")
		print("Up")
	elif velX < 96:
		$KidAnim.speed_scale = 1
		$KidAnim.play("kid_walk_right")
		print("right")
		print(parent.position.x )
	else:
		$KidAnim.stop()
		$KidAnim.speed_scale = 0.5
		print("stop")
		$"../../../AudioStreamPlayer2D3".stop()


	
	
		
	

	move_and_slide()
