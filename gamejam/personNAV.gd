extends CharacterBody2D
const SPEEDCONS: float = 30000

@export var target: Node2D  # Stores the MainCharacter when detected
@export var speed: float = 30000  # Adjust speed as needed

@onready var re_calc_timer: Timer = $ReCalcTimer
@onready var nav_agent: NavigationAgent2D = $NavAgent
@onready var chase_timer: Timer = $ChaseTimer


@onready var parent = get_parent()

func _ready():
	re_calc_timer.timeout.connect(_on_recalc_timer_timeout)
	
	nav_agent.path_desired_distance = 4.0
	nav_agent.target_desired_distance = 4.0
	
	call_deferred("actor_setup")
	
func actor_setup() -> void:
	await get_tree().physics_frame
	set_target_position(target.position)
	
func set_target_position(target_position: Vector2) -> void:
	nav_agent.target_position = target_position
	
func _on_recalc_timer_timeout() -> void:
	set_target_position(target.position)

func _physics_process(delta: float) -> void:
	if nav_agent.is_navigation_finished():
		return
	var cur_agent_pos = global_position
	var next_path_pos = nav_agent.get_next_path_position()
	
	velocity = cur_agent_pos.direction_to(next_path_pos) * speed * delta
	
	#var velY = position.y - lastPosY
	#var velX = position.x - lastPosX
	if abs(velocity.y) > abs(velocity.x):
		$AdAnim.speed_scale = abs(velocity.y / 300)
		if velocity.y > 0:
			$AdAnim.play("adult_walk_down")
		elif velocity.y < 0:
			$AdAnim.play("adult_walk_up")
	elif abs(velocity.y) < abs(velocity.x):
		$AdAnim.speed_scale = abs(velocity.x / 300)
		if velocity.x > 0:
			$AdAnim.play("adult_walk_right")
		elif velocity.x < 0:
			$AdAnim.play("adult_walk_left")
	else:
		$AdAnim.stop()
		$AdAnim.speed_scale = 0.5

	move_and_slide()
	
func _p_hide() -> void:
	target = parent.get_node("TeacherStart")
	#$LossArea/CollisionShape2D.disabled = true
	#global_position = Vector2(0, 0)
	#speed = 0
func _p_show() -> void:
	show()
	target = parent.get_node("MainCharacter")
	#speed = SPEEDCONS
	#$LossArea/CollisionShape2D.disabled = false
	#print($LossArea/CollisionShape2D.disabled)
