extends CharacterBody2D

var dialgs = true
const SPEED = 500.0

var player_frozen = false  # Default: player can move

var nodal = true
var dinteract = false
var done = true


func _physics_process(delta: float) -> void:
	if dinteract && Input.is_action_pressed('Interact')&& done:
		$Flashlight2.enabled = true
		$"../Area2D/PointLight2D".enabled = false
		DialogueManager.show_example_dialogue_balloon(load("res://flashlight.dialogue"), "start")
		dinteract = false
		done = false
	if get_tree().get_current_scene().get_name() == "before_school":
		$Light.enabled = false
	var shift = 1
	if Input.is_key_pressed(KEY_SHIFT):
		shift = 2
	else:
		shift = 1
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if dialgs:
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED * shift
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		var directiony := Input.get_axis("ui_up", "ui_down")
		if directiony and nodal:
			if Input.get_axis("ui_left", "ui_right"):
				velocity.y = directiony * SPEED
			else: 
				velocity.y = directiony * SPEED * shift
		elif nodal :
			velocity.y = move_toward(velocity.y, 0, SPEED)
		
		$KidAnim.speed_scale = 1.5 * shift
		if directiony:
			if directiony < 0:
				$KidAnim.play("kid_walk_up")
			elif directiony > 0:
				$KidAnim.play("kid_walk_down")
		elif direction:
			if direction < 0:
				$KidAnim.play("kid_walk_left")
			elif direction > 0:
				$KidAnim.play("kid_walk_right")
		else:
			$KidAnim.stop()
			
		if direction != 0 or directiony != 0:
			if shift == 2:
				if $AudioStreamPlayer2D.pitch_scale != 2.5:
					$AudioStreamPlayer2D.pitch_scale = 2.5
			else:
				if $AudioStreamPlayer2D.pitch_scale != 1.5:
					$AudioStreamPlayer2D.pitch_scale = 1.5

			if !$AudioStreamPlayer2D.playing:
				$AudioStreamPlayer2D.play()
		else:
			$AudioStreamPlayer2D.stop()

		move_and_slide()


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	nodal = false
	


func _on_timer_timeout() -> void:
	var player_frozen = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		dinteract = true
		
		
