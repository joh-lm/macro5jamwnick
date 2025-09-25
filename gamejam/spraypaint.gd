extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		get_tree().change_scene_to_file("res://schoolcutscene.tscn")
		
		# If you need to perform an action AFTER the scene changes,
		# handle it in the new scene's _ready() function or through signals.
