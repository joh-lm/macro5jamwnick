extends Area2D

var player_inside = false  # Flag to track if the player is inside
var rock1=0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if player_inside && Input.is_action_just_pressed('Interact') && rock1==0:
		DialogueManager.show_example_dialogue_balloon(load("res://searching1.dialogue"), "start")
		rock1=1
		return
	
		

func _on_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		player_inside = true
		$Control.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter": 
		player_inside = false
		$Control.visible = false
