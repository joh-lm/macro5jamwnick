extends Area2D

var donegame = false
var check = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if donegame && check:
		check = false
		donegame = false
		DialogueManager.show_example_dialogue_balloon(load("res://escaped.dialogue"), "start")
		$"../Timer".start()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter": 
		donegame = true


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://win.tscn")
