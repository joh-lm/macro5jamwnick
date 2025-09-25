extends Node2D

var nextToFODoor
var hasFOKey

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.show_example_dialogue_balloon(load("res://dialogue.dialogue"), "start")
	$MainCharacter.emit_signal("input_event")
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("Interact"):
		if nextToFODoor:
			if hasFOKey:
				$FrontOutsideDoor/FODoorLock.unlock()
				$FrontOutsideDoor/KeyFOD.hide()
			else:
				pass


	
	


func _on_rockwin_rock_key_found() -> void:
	hasFOKey = true
	$FrontOutsideDoor/KeyFOD.pHasKeyFOD = true
func _on_fo_door_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToFODoor = true
func _on_fo_door_area_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToFODoor = false
