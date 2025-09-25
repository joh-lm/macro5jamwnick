extends CharacterBody2D
const SPEEDCONS = 100

var lastPos: Vector2 = Vector2(0, 0)
var lastPosY = 0
var lastPosX = 0
var target: Node2D = null  # Stores the MainCharacter when detected
var speed: float = 100  # Adjust speed as needed
var followPath = true

@onready var parent = get_parent()
@onready var scanner = $Scanner1  # Assuming Scanner is the Area2D node

func _ready():
	if parent is PathFollow2D:
		parent = parent as PathFollow2D
		parent.progress_ratio = randf()
	else:
		push_error("Parent is not a PathFollow2D!")

func _physics_process(delta: float) -> void:
	if !followPath:
		parent.progress = 1500
		
	var velY = parent.position.y - lastPosY
	var velX = parent.position.x - lastPosX
	if abs(velY) > abs(velX):
		$AdAnim.speed_scale = abs(velY)
		if velY > 0:
			$AdAnim.play("adult_walk_down")
			scanner.rotation = deg_to_rad(0)  # Facing down
		elif velY < 0:
			$AdAnim.play("adult_walk_up")
			scanner.rotation = deg_to_rad(180)  # Facing up
	else:
		$AdAnim.speed_scale = abs(velX)
		if velX > 0:
			$AdAnim.play("adult_walk_right")
			scanner.rotation = deg_to_rad(-90)  # Facing right
		elif velX < 0:
			$AdAnim.play("adult_walk_left")
			scanner.rotation = deg_to_rad(90)  # Facing left
		else:
			$AdAnim.stop()
			$AdAnim.speed_scale = 0.5

		lastPosX = parent.position.x
		lastPosY = parent.position.y
			
		if velY != 0 or velX != 0:
			if $AudioStreamPlayer2D.pitch_scale != 1.5:
				$AudioStreamPlayer2D.pitch_scale = 1.5

			if !$AudioStreamPlayer2D.playing:
				$AudioStreamPlayer2D.play()
		else:
			$AudioStreamPlayer2D.stop()
	move_and_slide()  # Apply movement

func _p_hide() -> void:
	hide()
	#lastPos = global_position
	#global_position = Vector2(0, 0)
	parent.progress = 1500
	#speed = 0
	followPath = false
func _p_show(tarPos: Vector2) -> void:
	show()
	#global_position = lastPos ##MIGHT MAKE YOU LOSE IF TPS TO players curr location
	#global_position = Vector2(1191, 1973)
	parent.progress = 0# parent.get_parent().curve.get_closest_offset(tarPos)
	#speed = SPEEDCONS
	followPath = true
