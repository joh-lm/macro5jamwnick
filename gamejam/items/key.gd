extends CharacterBody2D

@export var speed = 800 
@export var vertical_offset = 180
@export var horizontal_offset = 100  # Added horizontal offset
@export var stop_distance = 10 
@export var dead_zone = 5 
@export var smooth_factor = 0.04 
@export var speed_multiplier = 1.5

@export var pHasKey = false

@onready var player = get_parent().get_parent().get_node("MainCharacter")

func _physics_process(_delta):
	if player:
		if pHasKey:
			# Apply both vertical and horizontal offsets
			var player_position = player.position - Vector2(horizontal_offset, vertical_offset)
			var distance = position.distance_to(player_position)
			var dynamic_speed = speed + (distance * speed_multiplier)

			if distance > stop_distance:
				var target_direction = (player_position - position).normalized()
				velocity = velocity.lerp(target_direction * dynamic_speed, smooth_factor)
				look_at(player_position)
			elif distance <= stop_distance + dead_zone:
				velocity = velocity.lerp(Vector2.ZERO, smooth_factor)

		move_and_slide()
		
