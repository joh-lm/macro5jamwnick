extends Area2D

signal rockKeyFound
var player_inside = false  # Flag to track if the player is inside
var rockw=0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if player_inside && Input.is_action_just_pressed('Interact') && rockw==0:
		DialogueManager.show_example_dialogue_balloon(load("res://searchingw.dialogue"), "start")
		rockw=1
		$GiveKeytimer.start()
		return

func _on_give_keytimer_timeout() -> void:
	emit_signal("rockKeyFound")
		

func _on_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter": 
		player_inside = true
		

func _on_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter": 
		player_inside = false
		
