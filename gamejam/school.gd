extends Node2D
var hasKey = false
var nextToDoor = false
var hasPrKey = false
var nextToPrDoor = false
var hasNuKey = false
var nextToNuDoor = false
var hasYaKey = false
var nextToYaDoor = false
var playerfront = false
var playernurse = false
var playeryard = false
var playerprincipal = false
var lockedder = true

func _ready() -> void:
	$Person._p_hide()
	DialogueManager.show_example_dialogue_balloon(load("res://caught.dialogue"), "start")
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_pressed("Interact"):
		if nextToDoor:
			if hasKey:
				$FrontDoor/MainDoorLock.unlock()
				$FrontDoor/KeyFrontD.hide()
			else:
				pass
				# Dialoguge: Looks like im locked in...
		elif nextToPrDoor:
			if hasPrKey:
				$PrincipalDoor/PrDoorLock.unlock()
				$PrincipalDoor/KeyPrD.hide()
		elif nextToNuDoor:
			if hasNuKey:
				$NurseDoor/NuDoorLock.unlock()
				$NurseDoor/KeyNuD.hide()
		elif nextToYaDoor:
			if hasYaKey:
				$YardDoor/YaDoorLock.unlock()
				$YardDoor/KeyYaD.hide()
	pass
	if playerfront && Input.is_action_just_pressed('Interact') && !hasKey: ##Frontdoor
		DialogueManager.show_example_dialogue_balloon(load("res://key1.dialogue"), "start")
		return
	if playernurse && Input.is_action_just_pressed('Interact') && !hasNuKey: ##Nurse
		DialogueManager.show_example_dialogue_balloon(load("res://key2.dialogue"), "start")
		return
	if playeryard && Input.is_action_just_pressed('Interact') && !hasYaKey: ##Yard
		DialogueManager.show_example_dialogue_balloon(load("res://key3.dialogue"), "start")
		return
	if playerprincipal && Input.is_action_just_pressed('Interact') && !hasPrKey: ##Pr
		DialogueManager.show_example_dialogue_balloon(load("res://key4.dialogue"), "start")
		return

func _on_pill_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		$Pills/Pills.hasPills = true

func _on_front_door_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter" && lockedder && !hasKey:
		DialogueManager.show_example_dialogue_balloon(load("res://lockedoor.dialogue"), "start")
		lockedder = false
		return
	if body.name == "MainCharacter":
		print("inside")
		nextToDoor = true
		playerfront = true
	
func _on_front_door_area_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter":
		print("left")
		nextToDoor = false
		playerfront = false
func _front_to_lobby(body: Node2D) -> void:
	if body.name == "MainCharacter":
		print("leaving.")
		get_tree().change_scene_to_file("res://escape_front.tscn")
func _on_key_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		hasKey = true
		print("key obtained")
		$FrontDoor/KeyFrontD.pHasKey = true

func _on_pr_door_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToPrDoor = true
		playerprincipal = true
func _on_pr_door_area_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToPrDoor = false
		playerprincipal = false
func _on_keyPrD_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		hasPrKey = true
		$PrincipalDoor/KeyPrD.pHasKeyPrD = true

func _on_nu_door_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToNuDoor = true
		playernurse = true
func _on_nu_door_area_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToNuDoor = false
		playernurse = false
func _on_keyNu_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		hasNuKey = true
		$NurseDoor/KeyNuD.pHasKeyNuD = true


func _on_ya_door_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToYaDoor = true
		playeryard = true
func _on_ya_door_area_body_exited(body: Node2D) -> void:
	if body.name == "MainCharacter":
		nextToYaDoor = false
		playeryard = false
func _on_keyYa_area_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		hasYaKey = true
		$YardDoor/KeyYaD.pHasKeyYaD = true


func _on_loss_area_body_entered(body: Node2D) -> void: #DEATH SCREEN
	if body.name == "MainCharacter":
		get_tree().change_scene_to_file("res://death.tscn")
func _on_chase_area_body_exited(body: Node2D) -> void: #ENABLE personNORMAL
	if body.name == "MainCharacter":
		$Person._p_hide()
		#move to path
		#enable person normal
		

func _on_scanner_detection(body: Node2D) -> void: #ENABLE personNAV
	if body.name == "MainCharacter":
		$Person.global_position = $Path2D/PathFollow2D/Person.global_position
		$Person._p_show()
		#disable personnormal
		$Path2D/PathFollow2D/Person._p_hide()

func _on_pr_start_area_entered(area: Area2D) -> void:
	print(area.name)
	if area.name == "LossArea":
		print("Personhide, start pathPerson")
		$Path2D/PathFollow2D/Person._p_show($Person.global_position)
		$Person.hide()
